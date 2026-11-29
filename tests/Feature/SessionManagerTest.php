<?php

namespace Tests\Feature;

use App\Listeners\LogSuccessfulLogin;
use App\Livewire\SessionManager;
use App\Models\Fakultas;
use App\Models\Prodi;
use App\Models\Session;
use App\Models\User;
use App\Models\UserAccessLog;
use Illuminate\Auth\Events\Login;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class SessionManagerTest extends TestCase
{
    use RefreshDatabase;

    public function test_session_manager_requires_level_1(): void
    {
        $userNormal = User::factory()->create(['level' => 0]);
        $this->actingAs($userNormal);

        Livewire::test(SessionManager::class)
            ->assertStatus(403);
    }

    public function test_session_manager_renders_realtime_stats_and_charts_for_admin(): void
    {
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST']);
        $prodi = Prodi::create([
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $admin = User::factory()->create(['level' => 1, 'name' => 'Admin Test']);
        $admin->profil()->create([
            'prodi' => 'S1 Informatika',
            'fakultas' => 'FST',
            'nidn' => '112233',
            'nik' => '112233',
            'nama_lengkap' => 'Admin Test',
            'gender' => 'L',
        ]);

        // Create sessions
        Session::forceCreate([
            'id' => 'session_1',
            'user_id' => $admin->id,
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Mozilla/5.0 (Windows NT 10.0)',
            'payload' => 'payload',
            'last_activity' => now()->timestamp,
        ]);

        Session::forceCreate([
            'id' => 'session_2',
            'user_id' => null,
            'ip_address' => '192.168.1.1',
            'user_agent' => 'Mozilla/5.0 (iPhone)',
            'payload' => 'payload',
            'last_activity' => now()->timestamp,
        ]);

        // Create user access log
        UserAccessLog::create([
            'user_id' => $admin->id,
            'user_name' => $admin->name,
            'prodi' => 'S1 Informatika',
            'role' => 'Admin',
            'ip_address' => '127.0.0.1',
            'user_agent' => 'Mozilla/5.0',
            'url' => 'http://localhost/sessions',
            'method' => 'GET',
            'event_type' => 'access',
        ]);

        $this->actingAs($admin);

        Livewire::test(SessionManager::class)
            ->assertStatus(200)
            ->assertSee('Traffic Akses Per Program Studi')
            ->assertSee('Dosen & User Paling Sering Akses', false)
            ->assertSee('Tren Jumlah Akses Harian')
            ->assertSee('Distribusi Perangkat & Browser', false)
            ->assertSee('S1 Informatika')
            ->assertSee('127.0.0.1');
    }

    public function test_log_successful_login_listener_creates_access_log(): void
    {
        $user = User::factory()->create([
            'name' => 'Dosen FST',
            'role' => 'dosen',
        ]);

        $event = new Login('web', $user, false);
        $listener = new LogSuccessfulLogin;
        $listener->handle($event);

        $this->assertDatabaseHas('user_access_logs', [
            'user_id' => $user->id,
            'user_name' => 'Dosen FST',
            'event_type' => 'login',
        ]);
    }
}
