<?php

namespace App\Http\Middleware;

use App\Models\UserAccessLog;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class TrackUserAccess
{
    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        // Hanya catat request GET/POST web biasa, abaikan asset & polling livewire internal
        if ($this->shouldLogRequest($request)) {
            $this->logAccess($request);
        }

        return $response;
    }

    protected function shouldLogRequest(Request $request): bool
    {
        $path = $request->path();

        // Abaikan endpoint polling/update livewire, debug, asset
        if (str_starts_with($path, 'livewire/') ||
            str_starts_with($path, 'up') ||
            str_starts_with($path, '_debugbar') ||
            str_contains($path, '.css') ||
            str_contains($path, '.js') ||
            str_contains($path, '.png') ||
            str_contains($path, '.jpg') ||
            str_contains($path, '.ico') ||
            str_contains($path, '.svg') ||
            str_contains($path, '.woff')
        ) {
            return false;
        }

        return true;
    }

    protected function logAccess(Request $request): void
    {
        try {
            $user = Auth::user();
            $userId = $user?->id;
            $userName = $user?->name;
            $prodi = $user?->profil?->prodi ?? $user?->dosenProfil?->prodi;
            $role = $user?->role ?? ($user ? 'User' : 'Guest');

            $ip = $request->ip();
            $userAgent = substr($request->userAgent() ?? '', 0, 500);
            $url = substr($request->fullUrl(), 0, 255);
            $method = $request->method();

            // Debounce: cegah duplikat log untuk user & URL yang sama dalam 2 menit terakhir
            $recentLogExists = UserAccessLog::where('user_id', $userId)
                ->where('ip_address', $ip)
                ->where('url', $url)
                ->where('created_at', '>=', now()->subMinutes(2))
                ->exists();

            if (! $recentLogExists) {
                UserAccessLog::create([
                    'user_id' => $userId,
                    'user_name' => $userName,
                    'prodi' => $prodi,
                    'role' => $role,
                    'ip_address' => $ip,
                    'user_agent' => $userAgent,
                    'url' => $url,
                    'method' => $method,
                    'event_type' => 'access',
                ]);
            }
        } catch (\Throwable $e) {
            // Silence exception so response is not blocked
        }
    }
}
