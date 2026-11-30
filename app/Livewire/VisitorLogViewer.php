<?php

namespace App\Livewire;

use App\Http\Middleware\EnsureVisitorPagePassword;
use App\Models\WebsiteVisitor;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;
use Livewire\Component;
use Livewire\WithPagination;

class VisitorLogViewer extends Component
{
    use WithPagination;

    public string $search = '';

    public string $userType = '';

    public string $deviceType = '';

    public int $perPage = 25;

    /**
     * Guard component initialization against unauthorized access.
     */
    public function mount(): void
    {
        if (! EnsureVisitorPagePassword::isAuthorized(request())) {
            abort(403);
        }
    }

    /**
     * Reset pagination when search query changes.
     */
    public function updatingSearch(): void
    {
        $this->resetPage();
    }

    /**
     * Reset pagination when user type filter changes.
     */
    public function updatingUserType(): void
    {
        $this->resetPage();
    }

    /**
     * Reset pagination when device type filter changes.
     */
    public function updatingDeviceType(): void
    {
        $this->resetPage();
    }

    /**
     * Reset pagination when page size changes.
     */
    public function updatingPerPage(): void
    {
        $this->resetPage();
    }

    /**
     * Render the global per-device visitor log page.
     */
    public function render(): View
    {
        if (! EnsureVisitorPagePassword::isAuthorized(request())) {
            abort(403);
        }

        $todayStartUtc = now('Asia/Jakarta')->startOfDay()->utc();
        $todayEndUtc = now('Asia/Jakarta')->endOfDay()->utc();

        $totalUniqueDevices = WebsiteVisitor::query()->count();
        $todayDevicesCount = WebsiteVisitor::query()
            ->whereBetween('first_visited_at', [$todayStartUtc, $todayEndUtc])
            ->count();
        $identifiedUsersCount = WebsiteVisitor::query()->whereNotNull('user_id')->count();
        $guestDevicesCount = WebsiteVisitor::query()->whereNull('user_id')->count();
        $mobileDevicesCount = WebsiteVisitor::query()->whereIn('device_type', ['Mobile', 'Tablet'])->count();
        $desktopDevicesCount = WebsiteVisitor::query()->where('device_type', 'Desktop')->count();

        $query = WebsiteVisitor::query()
            ->with('user')
            ->orderByDesc('last_visited_at')
            ->orderByDesc('id');

        $trimmedSearch = trim($this->search);

        if ($trimmedSearch !== '') {
            $like = "%{$trimmedSearch}%";
            $query->where(function (Builder $builder) use ($like): void {
                $builder->where('user_name', 'like', $like)
                    ->orWhere('user_role', 'like', $like)
                    ->orWhere('prodi', 'like', $like)
                    ->orWhere('ip_address', 'like', $like)
                    ->orWhere('browser', 'like', $like)
                    ->orWhere('platform', 'like', $like)
                    ->orWhere('device_type', 'like', $like)
                    ->orWhere('first_url', 'like', $like)
                    ->orWhere('last_url', 'like', $like)
                    ->orWhere('user_agent', 'like', $like);
            });
        }

        if ($this->userType === 'logged_in') {
            $query->whereNotNull('user_id');
        } elseif ($this->userType === 'guest') {
            $query->whereNull('user_id');
        }

        if ($this->deviceType !== '') {
            $query->where('device_type', $this->deviceType);
        }

        $perPage = in_array($this->perPage, [15, 25, 50, 100], true) ? $this->perPage : 25;
        $visitors = $query->paginate($perPage);

        $layout = Auth::check() ? 'layouts.app' : 'layouts.guest';

        return view('livewire.visitor-log-viewer', [
            'visitors' => $visitors,
            'totalUniqueDevices' => $totalUniqueDevices,
            'todayDevicesCount' => $todayDevicesCount,
            'identifiedUsersCount' => $identifiedUsersCount,
            'guestDevicesCount' => $guestDevicesCount,
            'mobileDevicesCount' => $mobileDevicesCount,
            'desktopDevicesCount' => $desktopDevicesCount,
        ])->layout($layout);
    }
}
