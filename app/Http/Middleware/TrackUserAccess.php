<?php

namespace App\Http\Middleware;

use App\Models\UserAccessLog;
use App\Models\WebsiteVisitor;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Str;
use Symfony\Component\HttpFoundation\Response;

class TrackUserAccess
{
    public const DEVICE_COOKIE_NAME = 'simpobe_device_id';

    public const SESSION_VISITOR_TOKEN_KEY = 'visitor_device_recorded_token';

    public const SESSION_VISITOR_USER_KEY = 'visitor_device_recorded_user_id';

    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        if ($this->shouldLogRequest($request)) {
            $this->logAccess($request);
        }

        if ($this->shouldRecordDeviceVisitor($request, $response)) {
            $this->recordUniqueDeviceVisitor($request);
        }

        return $response;
    }

    /**
     * Determine whether the request should be logged to user access logs.
     */
    protected function shouldLogRequest(Request $request): bool
    {
        $path = ltrim($request->path(), '/');

        if (
            $path === 'livewire' ||
            str_starts_with($path, 'livewire/') ||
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

    /**
     * Determine whether the request qualifies for global 1x per-device visitor tracking.
     */
    protected function shouldRecordDeviceVisitor(Request $request, Response $response): bool
    {
        if (! $request->isMethod('GET')) {
            return false;
        }

        if ($response->getStatusCode() >= 400) {
            return false;
        }

        if (! $this->shouldLogRequest($request)) {
            return false;
        }

        $path = ltrim($request->path(), '/');

        if (
            $path === 'favicon.ico' ||
            $path === 'robots.txt' ||
            str_starts_with($path, '_ignition') ||
            str_starts_with($path, 'sanctum/') ||
            str_contains($path, '.jpeg') ||
            str_contains($path, '.gif') ||
            str_contains($path, '.webp') ||
            str_contains($path, '.map')
        ) {
            return false;
        }

        return true;
    }

    /**
     * Record detailed request access log.
     */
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

    /**
     * Record global website visitor once per device storage/session without logging refreshes.
     */
    protected function recordUniqueDeviceVisitor(Request $request): void
    {
        try {
            $user = Auth::user();
            $userId = $user?->id;

            $cookieToken = $request->cookie(self::DEVICE_COOKIE_NAME);
            $hasValidCookieToken = is_string($cookieToken) && $cookieToken !== '' && strlen($cookieToken) <= 64;

            $hasSession = $request->hasSession();
            $sessionToken = $hasSession ? $request->session()->get(self::SESSION_VISITOR_TOKEN_KEY) : null;
            $sessionUserId = $hasSession ? $request->session()->get(self::SESSION_VISITOR_USER_KEY) : null;

            if ($hasValidCookieToken && is_string($sessionToken) && hash_equals($cookieToken, $sessionToken)) {
                if ($userId === null || $sessionUserId === $userId) {
                    return;
                }

                $existingVisitor = WebsiteVisitor::query()
                    ->where('device_token', $cookieToken)
                    ->first();

                if ($existingVisitor !== null) {
                    $existingVisitor->update([
                        'user_id' => $userId,
                        'user_name' => $user->name,
                        'user_role' => $user->role ?? 'User',
                        'prodi' => $user->profil?->prodi ?? $user->dosenProfil?->prodi,
                    ]);
                    $request->session()->put(self::SESSION_VISITOR_USER_KEY, $userId);

                    return;
                }
            }

            if ($hasValidCookieToken) {
                $existingVisitor = WebsiteVisitor::query()
                    ->where('device_token', $cookieToken)
                    ->first();

                if ($existingVisitor !== null) {
                    if ($userId !== null && $existingVisitor->user_id !== $userId) {
                        $existingVisitor->update([
                            'user_id' => $userId,
                            'user_name' => $user->name,
                            'user_role' => $user->role ?? 'User',
                            'prodi' => $user->profil?->prodi ?? $user->dosenProfil?->prodi,
                        ]);
                    }

                    if ($hasSession) {
                        $request->session()->put(self::SESSION_VISITOR_TOKEN_KEY, $existingVisitor->device_token);
                        $request->session()->put(self::SESSION_VISITOR_USER_KEY, $userId ?? $existingVisitor->user_id);
                    }

                    return;
                }
            }

            $deviceToken = $hasValidCookieToken ? $cookieToken : (string) Str::uuid();
            $userName = $user?->name;
            $prodi = $user?->profil?->prodi ?? $user?->dosenProfil?->prodi;
            $role = $user?->role ?? ($user ? 'User' : 'Guest');

            $ip = $request->ip();
            $userAgent = substr((string) ($request->userAgent() ?? ''), 0, 1000);
            $currentUrl = substr($request->fullUrl(), 0, 500);
            $refererHeader = $request->headers->get('referer');
            $referer = is_string($refererHeader) && $refererHeader !== '' ? substr($refererHeader, 0, 500) : null;
            $parsedAgent = WebsiteVisitor::parseUserAgent($userAgent);
            $now = now();

            WebsiteVisitor::query()->create([
                'device_token' => $deviceToken,
                'device_fingerprint' => null,
                'user_id' => $userId,
                'user_name' => $userName,
                'user_role' => $role,
                'prodi' => $prodi,
                'ip_address' => $ip,
                'user_agent' => $userAgent,
                'device_type' => $parsedAgent['device_type'],
                'browser' => $parsedAgent['browser'],
                'platform' => $parsedAgent['platform'],
                'first_url' => $currentUrl,
                'last_url' => $currentUrl,
                'referer' => $referer,
                'visit_count' => 1,
                'first_visited_at' => $now,
                'last_visited_at' => $now,
            ]);

            if (! $hasValidCookieToken) {
                Cookie::queue(cookie(self::DEVICE_COOKIE_NAME, $deviceToken, 60 * 24 * 365 * 5));
            }

            if ($hasSession) {
                $request->session()->put(self::SESSION_VISITOR_TOKEN_KEY, $deviceToken);
                $request->session()->put(self::SESSION_VISITOR_USER_KEY, $userId);
            }
        } catch (\Throwable $e) {
            // Silence exception so response is not blocked
        }
    }
}
