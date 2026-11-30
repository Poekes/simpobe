<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class EnsureVisitorPagePassword
{
    public const SESSION_KEY = 'visitor_page_authorized_token';

    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        if (self::isAuthorized($request)) {
            return $next($request);
        }

        if ($request->expectsJson() || $request->header('X-Livewire')) {
            abort(403, 'Akses ditolak. Silakan masukkan password halaman pengunjung.');
        }

        return response()->view('visitors.password', [
            'isPasswordConfigured' => self::configuredPassword() !== null,
        ]);
    }

    /**
     * Get the configured visitor page password from config.
     */
    public static function configuredPassword(): ?string
    {
        $password = config('services.visitor_page.password');

        if (! is_string($password) || $password === '') {
            return null;
        }

        return $password;
    }

    /**
     * Generate the expected session verification token for the current password.
     */
    public static function expectedToken(): ?string
    {
        $password = self::configuredPassword();

        if ($password === null) {
            return null;
        }

        return hash_hmac('sha256', $password, (string) config('app.key'));
    }

    /**
     * Determine whether the current request session is authorized.
     */
    public static function isAuthorized(Request $request): bool
    {
        $expectedToken = self::expectedToken();

        if ($expectedToken === null) {
            return false;
        }

        $sessionToken = $request->hasSession()
            ? $request->session()->get(self::SESSION_KEY)
            : session()->get(self::SESSION_KEY);

        return is_string($sessionToken) && hash_equals($expectedToken, $sessionToken);
    }

    /**
     * Verify a plain-text password input against the configured password.
     */
    public static function matchesPassword(string $input): bool
    {
        $configuredPassword = self::configuredPassword();

        if ($configuredPassword === null) {
            return false;
        }

        return hash_equals($configuredPassword, $input);
    }

    /**
     * Mark the current session as authorized for the visitor log page.
     */
    public static function authorizeSession(Request $request): void
    {
        $expectedToken = self::expectedToken();

        if ($expectedToken !== null && $request->hasSession()) {
            $request->session()->put(self::SESSION_KEY, $expectedToken);
        }
    }

    /**
     * Revoke visitor log page authorization from the current session.
     */
    public static function clearSessionAuthorization(Request $request): void
    {
        if ($request->hasSession()) {
            $request->session()->forget(self::SESSION_KEY);
        }
    }
}
