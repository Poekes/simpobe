<?php

namespace App\Listeners;

use App\Models\UserAccessLog;
use Illuminate\Auth\Events\Login;

class LogSuccessfulLogin
{
    /**
     * Handle the event.
     */
    public function handle(Login $event): void
    {
        try {
            $user = $event->user;
            if (! $user) {
                return;
            }

            $request = request();
            $prodi = $user->profil?->prodi ?? $user->dosenProfil?->prodi;
            $role = $user->role ?? 'User';

            UserAccessLog::create([
                'user_id' => $user->id,
                'user_name' => $user->name,
                'prodi' => $prodi,
                'role' => $role,
                'ip_address' => $request->ip(),
                'user_agent' => substr($request->userAgent() ?? '', 0, 500),
                'url' => substr($request->fullUrl(), 0, 255),
                'method' => 'POST',
                'event_type' => 'login',
            ]);
        } catch (\Throwable $e) {
            // Silence exception
        }
    }
}
