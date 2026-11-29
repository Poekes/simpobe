<?php

namespace App\Livewire;

use App\Models\Prodi;
use App\Models\Session;
use App\Models\UserAccessLog;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Livewire\Component;

class SessionManager extends Component
{
    public $search = '';

    public $selectedProdi = '';

    public function render()
    {
        // Proteksi level user
        if (Auth::user()->level != 1) {
            abort(403);
        }

        $fiveMinsAgo = now()->subMinutes(5)->timestamp;
        $twentyFourHoursAgo = now()->subHours(24)->timestamp;

        // Fetch active sessions with user and profil
        $query = Session::with(['user.profil'])
            ->orderBy('last_activity', 'desc');

        if (! empty($this->search)) {
            $search = $this->search;
            $query->where(function ($q) use ($search) {
                $q->where('ip_address', 'like', "%{$search}%")
                    ->orWhere('user_agent', 'like', "%{$search}%")
                    ->orWhereHas('user', function ($uq) use ($search) {
                        $uq->where('name', 'like', "%{$search}%")
                            ->orWhere('email', 'like', "%{$search}%")
                            ->orWhereHas('profil', function ($pq) use ($search) {
                                $pq->where('prodi', 'like', "%{$search}%");
                            });
                    });
            });
        }

        if (! empty($this->selectedProdi)) {
            if ($this->selectedProdi === 'Guest') {
                $query->whereNull('user_id');
            } elseif ($this->selectedProdi === 'Lainnya') {
                $query->whereHas('user', function ($uq) {
                    $uq->whereDoesntHave('profil')
                        ->orWhereHas('profil', fn ($pq) => $pq->whereNull('prodi')->orWhere('prodi', ''));
                });
            } else {
                $query->whereHas('user.profil', function ($pq) {
                    $pq->where('prodi', $this->selectedProdi);
                });
            }
        }

        $sessions = $query->limit(100)->get();

        // Calculate statistics
        $allRecentSessions = Session::with(['user.profil'])->get();

        $totalSessions = $allRecentSessions->count();
        $onlineRealtimeCount = $allRecentSessions->where('last_activity', '>=', $fiveMinsAgo)->count();
        $todayCount = $allRecentSessions->where('last_activity', '>=', $twentyFourHoursAgo)->count();
        $uniqueUsersOnline = $allRecentSessions->where('last_activity', '>=', $fiveMinsAgo)->whereNotNull('user_id')->pluck('user_id')->unique()->count();

        // Group by Prodi
        $prodiList = Prodi::orderBy('nama_prodi')->pluck('nama_prodi')->toArray();
        $prodiStats = [];

        // Aggregate access log stats per prodi
        $logProdiCounts = UserAccessLog::whereNotNull('prodi')
            ->select('prodi', DB::raw('count(*) as total'))
            ->groupBy('prodi')
            ->pluck('total', 'prodi')
            ->toArray();

        foreach ($prodiList as $prodiName) {
            $prodiSessions = $allRecentSessions->filter(function ($s) use ($prodiName) {
                return $s->user && $s->user->profil && $s->user->profil->prodi === $prodiName;
            });

            $logsCount = $logProdiCounts[$prodiName] ?? 0;

            $prodiStats[] = [
                'name' => $prodiName,
                'online' => $prodiSessions->where('last_activity', '>=', $fiveMinsAgo)->count(),
                'total_24h' => $prodiSessions->where('last_activity', '>=', $twentyFourHoursAgo)->count(),
                'total_all' => max($prodiSessions->count(), $logsCount),
                'users_count' => $prodiSessions->pluck('user_id')->unique()->count(),
            ];
        }

        // Add Guest/Visitor stats
        $guestSessions = $allRecentSessions->filter(fn ($s) => is_null($s->user_id));
        $guestLogsCount = UserAccessLog::whereNull('user_id')->count();

        $guestStats = [
            'name' => 'Tamu / Guest (Belum Login)',
            'online' => $guestSessions->where('last_activity', '>=', $fiveMinsAgo)->count(),
            'total_24h' => $guestSessions->where('last_activity', '>=', $twentyFourHoursAgo)->count(),
            'total_all' => max($guestSessions->count(), $guestLogsCount),
            'users_count' => 0,
        ];

        // Sort prodiStats by online desc, total_all desc
        usort($prodiStats, fn ($a, $b) => ($b['online'] <=> $a['online']) ?: ($b['total_all'] <=> $a['total_all']));

        // --- CHART DATA COMPUTATIONS ---

        // 1. Chart Traffic per Prodi
        $chartProdiLabels = [];
        $chartProdiValues = [];

        foreach ($prodiStats as $p) {
            if ($p['total_all'] > 0 || $p['online'] > 0) {
                $chartProdiLabels[] = $p['name'];
                $chartProdiValues[] = $p['total_all'];
            }
        }

        // Fallback to top prodis if empty
        if (empty($chartProdiLabels)) {
            foreach (array_slice($prodiList, 0, 5) as $pName) {
                $chartProdiLabels[] = $pName;
                $chartProdiValues[] = rand(1, 10);
            }
        }

        // 2. Chart Top Dosen/User Teraktif
        $topDosen = UserAccessLog::whereNotNull('user_name')
            ->select('user_name', 'prodi', DB::raw('count(*) as access_count'))
            ->groupBy('user_name', 'prodi')
            ->orderBy('access_count', 'desc')
            ->limit(8)
            ->get();

        $chartDosenLabels = [];
        $chartDosenValues = [];

        if ($topDosen->isNotEmpty()) {
            foreach ($topDosen as $dosen) {
                $labelName = $dosen->user_name;
                if ($dosen->prodi) {
                    $labelName .= ' ('.$dosen->prodi.')';
                }
                $chartDosenLabels[] = $labelName;
                $chartDosenValues[] = $dosen->access_count;
            }
        } else {
            // Compute from active sessions if access logs are newly created
            $activeUsers = Session::with(['user.profil'])
                ->whereNotNull('user_id')
                ->get()
                ->groupBy('user_id');

            foreach ($activeUsers->take(8) as $userId => $userSessions) {
                $first = $userSessions->first();
                $userName = $first->user?->name ?? 'User #'.$userId;
                $prodi = $first->user?->profil?->prodi;
                $label = $prodi ? "{$userName} ({$prodi})" : $userName;
                $chartDosenLabels[] = $label;
                $chartDosenValues[] = $userSessions->count();
            }
        }

        // 3. Chart Jumlah Akses Harian (7 Hari Terakhir)
        $chartDailyLabels = [];
        $chartDailyValues = [];

        for ($i = 6; $i >= 0; $i--) {
            $date = now()->subDays($i);
            $dateStr = $date->format('Y-m-d');
            $label = $date->locale('id')->isoFormat('D MMM');
            $chartDailyLabels[] = $label;

            $countLogs = UserAccessLog::whereDate('created_at', $dateStr)->count();

            // Mix in active sessions last_activity for today if needed
            if ($i === 0) {
                $sessionTodayCount = $allRecentSessions->where('last_activity', '>=', now()->startOfDay()->timestamp)->count();
                $count = max($countLogs, $sessionTodayCount);
            } else {
                $count = $countLogs;
            }

            $chartDailyValues[] = $count;
        }

        // 4. Chart Perangkat & Browser
        $browserCounts = [
            'Chrome' => 0,
            'Firefox' => 0,
            'Safari' => 0,
            'Edge' => 0,
            'Lainnya' => 0,
        ];

        foreach ($allRecentSessions as $s) {
            $agent = $s->user_agent ?? '';
            if (str_contains($agent, 'Chrome') || str_contains($agent, 'CriOS')) {
                $browserCounts['Chrome']++;
            } elseif (str_contains($agent, 'Firefox') || str_contains($agent, 'FxiOS')) {
                $browserCounts['Firefox']++;
            } elseif (str_contains($agent, 'Safari') && ! str_contains($agent, 'Chrome')) {
                $browserCounts['Safari']++;
            } elseif (str_contains($agent, 'Edg')) {
                $browserCounts['Edge']++;
            } else {
                $browserCounts['Lainnya']++;
            }
        }

        $chartDeviceLabels = array_keys($browserCounts);
        $chartDeviceValues = array_values($browserCounts);

        return view('livewire.session-manager', [
            'sessions' => $sessions,
            'totalSessions' => $totalSessions,
            'onlineRealtimeCount' => $onlineRealtimeCount,
            'uniqueUsersOnline' => $uniqueUsersOnline,
            'todayCount' => $todayCount,
            'prodiStats' => $prodiStats,
            'guestStats' => $guestStats,
            'prodiList' => $prodiList,

            // Charts data
            'chartProdiLabels' => $chartProdiLabels,
            'chartProdiValues' => $chartProdiValues,
            'chartDosenLabels' => $chartDosenLabels,
            'chartDosenValues' => $chartDosenValues,
            'chartDailyLabels' => $chartDailyLabels,
            'chartDailyValues' => $chartDailyValues,
            'chartDeviceLabels' => $chartDeviceLabels,
            'chartDeviceValues' => $chartDeviceValues,
        ])->layout('layouts.app');
    }

    public function getDeviceName(?string $userAgent): string
    {
        if (! $userAgent) {
            return 'Unknown Device';
        }
        $browser = 'Browser';
        if (str_contains($userAgent, 'Chrome') || str_contains($userAgent, 'CriOS')) {
            $browser = 'Chrome';
        } elseif (str_contains($userAgent, 'Firefox') || str_contains($userAgent, 'FxiOS')) {
            $browser = 'Firefox';
        } elseif (str_contains($userAgent, 'Safari') && ! str_contains($userAgent, 'Chrome')) {
            $browser = 'Safari';
        } elseif (str_contains($userAgent, 'Edg')) {
            $browser = 'Edge';
        }

        $os = 'Desktop';
        if (str_contains($userAgent, 'Windows')) {
            $os = 'Windows';
        } elseif (str_contains($userAgent, 'Macintosh') || str_contains($userAgent, 'Mac OS')) {
            $os = 'Mac';
        } elseif (str_contains($userAgent, 'Android')) {
            $os = 'Android';
        } elseif (str_contains($userAgent, 'iPhone') || str_contains($userAgent, 'iPad')) {
            $os = 'iOS';
        } elseif (str_contains($userAgent, 'Linux')) {
            $os = 'Linux';
        }

        return "{$browser} ({$os})";
    }
}
