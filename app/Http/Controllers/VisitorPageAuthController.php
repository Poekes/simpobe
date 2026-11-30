<?php

namespace App\Http\Controllers;

use App\Http\Middleware\EnsureVisitorPagePassword;
use App\Http\Requests\VisitorPagePasswordRequest;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;

class VisitorPageAuthController extends Controller
{
    /**
     * Verify the password from .env and unlock the visitor log page in session.
     */
    public function store(VisitorPagePasswordRequest $request): RedirectResponse
    {
        if (EnsureVisitorPagePassword::configuredPassword() === null) {
            return redirect()
                ->route('visitors.index')
                ->withErrors(['password' => 'Password halaman pengunjung belum diatur di .env (password_page_pengunjung).']);
        }

        $rateLimitKey = 'visitor-page-auth:'.$request->ip();

        if (RateLimiter::tooManyAttempts($rateLimitKey, 15)) {
            $seconds = RateLimiter::availableIn($rateLimitKey);

            return redirect()
                ->route('visitors.index')
                ->withErrors(['password' => "Terlalu banyak percobaan. Silakan coba lagi dalam {$seconds} detik."]);
        }

        $password = $request->string('password')->toString();

        if (! EnsureVisitorPagePassword::matchesPassword($password)) {
            RateLimiter::hit($rateLimitKey, 60);

            return redirect()
                ->route('visitors.index')
                ->withErrors(['password' => 'Password yang dimasukkan salah.']);
        }

        RateLimiter::clear($rateLimitKey);
        EnsureVisitorPagePassword::authorizeSession($request);

        return redirect()->route('visitors.index');
    }

    /**
     * Lock the visitor log page by clearing the session authorization.
     */
    public function destroy(Request $request): RedirectResponse
    {
        EnsureVisitorPagePassword::clearSessionAuthorization($request);

        return redirect()
            ->route('visitors.index')
            ->with('status', 'Halaman catatan pengunjung telah dikunci kembali.');
    }
}
