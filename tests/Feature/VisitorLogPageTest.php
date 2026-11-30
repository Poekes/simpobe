<?php

namespace Tests\Feature;

use App\Http\Middleware\EnsureVisitorPagePassword;
use App\Http\Middleware\TrackUserAccess;
use App\Livewire\VisitorLogViewer;
use App\Models\Fakultas;
use App\Models\Prodi;
use App\Models\User;
use App\Models\WebsiteVisitor;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class VisitorLogPageTest extends TestCase
{
    use RefreshDatabase;

    public function test_visitor_page_shows_password_prompt_when_not_authenticated(): void
    {
        config(['services.visitor_page.password' => 'rahasia-pengunjung']);

        $response = $this->get('/lihat/pengunjung');

        $response->assertStatus(200);
        $response->assertSee('Password Halaman Pengunjung');
        $response->assertSee('name="password"', false);
        $response->assertDontSee('Daftar Perangkat Pengunjung Global');
    }

    public function test_visitor_page_rejects_wrong_password_and_fails_closed_when_unconfigured(): void
    {
        config(['services.visitor_page.password' => null]);

        $this->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Password Belum Dikonfigurasi');

        $this->post('/lihat/pengunjung', ['password' => 'anything'])
            ->assertRedirect('/lihat/pengunjung')
            ->assertSessionHasErrors('password');

        config(['services.visitor_page.password' => 'rahasia-123']);

        $this->post('/lihat/pengunjung', ['password' => ''])
            ->assertSessionHasErrors('password');

        $this->post('/lihat/pengunjung', ['password' => 'salah'])
            ->assertRedirect('/lihat/pengunjung')
            ->assertSessionHasErrors('password');

        $this->get('/lihat/pengunjung')
            ->assertSee('Password Halaman Pengunjung')
            ->assertDontSee('Daftar Perangkat Pengunjung Global');
    }

    public function test_visitor_page_unlocks_with_env_password_invalidates_when_changed_and_locks_back(): void
    {
        config(['services.visitor_page.password' => 'rahasia-123']);

        WebsiteVisitor::factory()->create([
            'user_name' => 'Dr. Andi Pengunjung',
            'ip_address' => '10.20.30.40',
            'browser' => 'Chrome',
            'platform' => 'Windows',
            'device_type' => 'Desktop',
        ]);

        $this->post('/lihat/pengunjung', ['password' => 'rahasia-123'])
            ->assertRedirect('/lihat/pengunjung');

        $this->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Daftar Perangkat Pengunjung Global')
            ->assertSee('Dr. Andi Pengunjung')
            ->assertSee('10.20.30.40');

        config(['services.visitor_page.password' => 'password-baru']);

        $this->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Password Halaman Pengunjung')
            ->assertDontSee('Daftar Perangkat Pengunjung Global');

        $this->post('/lihat/pengunjung', ['password' => 'password-baru'])
            ->assertRedirect('/lihat/pengunjung');

        $this->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Daftar Perangkat Pengunjung Global');

        $this->post('/lihat/pengunjung/lock')
            ->assertRedirect('/lihat/pengunjung');

        $this->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Password Halaman Pengunjung')
            ->assertDontSee('Daftar Perangkat Pengunjung Global');
    }

    public function test_livewire_visitor_log_viewer_blocks_unauthorized_access_and_filters_authorized_data(): void
    {
        config(['services.visitor_page.password' => 'rahasia-livewire']);

        Livewire::test(VisitorLogViewer::class)
            ->assertStatus(403);

        $user = User::factory()->create(['name' => 'Budi Santoso', 'role' => 'dosen']);

        WebsiteVisitor::factory()->create([
            'user_id' => $user->id,
            'user_name' => 'Budi Santoso',
            'user_role' => 'dosen',
            'prodi' => 'S1 Informatika',
            'device_type' => 'Desktop',
            'browser' => 'Chrome',
            'platform' => 'Windows',
            'ip_address' => '192.168.10.11',
        ]);

        WebsiteVisitor::factory()->create([
            'user_id' => null,
            'user_name' => null,
            'user_role' => 'Guest',
            'device_type' => 'Mobile',
            'browser' => 'Safari',
            'platform' => 'iOS',
            'ip_address' => '172.16.0.5',
        ]);

        session([
            EnsureVisitorPagePassword::SESSION_KEY => EnsureVisitorPagePassword::expectedToken(),
        ]);

        Livewire::test(VisitorLogViewer::class)
            ->assertStatus(200)
            ->assertSee('Budi Santoso')
            ->assertSee('Tamu / Guest')
            ->set('userType', 'logged_in')
            ->assertSee('Budi Santoso')
            ->assertDontSee('172.16.0.5')
            ->set('userType', 'guest')
            ->assertSee('172.16.0.5')
            ->assertDontSee('Budi Santoso')
            ->set('userType', '')
            ->set('deviceType', 'Mobile')
            ->assertSee('Safari')
            ->assertDontSee('192.168.10.11')
            ->set('deviceType', '')
            ->set('search', 'S1 Informatika')
            ->assertSee('Budi Santoso')
            ->assertDontSee('172.16.0.5');
    }

    public function test_global_website_tracking_records_once_per_device_even_across_pages_and_ip_change(): void
    {
        $chromeUa = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';

        $firstResponse = $this->withHeaders(['User-Agent' => $chromeUa])->get('/');
        $firstResponse->assertStatus(200);
        $firstResponse->assertCookie(TrackUserAccess::DEVICE_COOKIE_NAME);

        $this->assertDatabaseCount('website_visitors', 1);

        $this->withHeaders(['User-Agent' => $chromeUa])->get('/informasi-kurikulum')->assertStatus(200);
        $this->withHeaders(['User-Agent' => $chromeUa])->get('/panduan')->assertStatus(200);
        $this->withHeaders(['User-Agent' => $chromeUa])->get('/login')->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 1);

        $visitor = WebsiteVisitor::firstOrFail();

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $visitor->device_token)
            ->withServerVariables(['REMOTE_ADDR' => '10.99.88.77'])
            ->withHeaders(['User-Agent' => $chromeUa])
            ->get('/')
            ->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 1);

        $visitor->refresh();
        $this->assertSame(5, $visitor->visit_count);
        $this->assertSame('Desktop', $visitor->device_type);
        $this->assertSame('Chrome', $visitor->browser);
        $this->assertSame('Windows', $visitor->platform);
        $this->assertSame(url('/'), (string) $visitor->first_url);
    }

    public function test_distinct_devices_are_recorded_separately_and_login_enriches_same_device(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
        ]);

        $user = User::factory()->create([
            'name' => 'Dosen Informatika',
            'role' => 'dosen',
        ]);

        $user->profil()->create([
            'nik' => '998877',
            'nidn' => '998877',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'FST',
        ]);

        $desktopUa = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/132.0';
        $mobileUa = 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1';

        $this->withHeaders(['User-Agent' => $desktopUa])->get('/')->assertStatus(200);
        $this->assertDatabaseCount('website_visitors', 1);

        $this->actingAs($user)
            ->withHeaders(['User-Agent' => $desktopUa])
            ->get('/dashboard')
            ->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 1);

        $desktopVisitor = WebsiteVisitor::firstOrFail();
        $this->assertSame($user->id, $desktopVisitor->user_id);
        $this->assertSame('Dosen Informatika', $desktopVisitor->user_name);
        $this->assertSame('S1 Informatika', $desktopVisitor->prodi);
        $this->assertSame('Firefox', $desktopVisitor->browser);

        $this->app['auth']->forgetGuards();

        $this->withHeaders(['User-Agent' => $mobileUa])->get('/informasi-kurikulum')->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 2);
        $this->assertDatabaseHas('website_visitors', [
            'device_type' => 'Mobile',
            'browser' => 'Safari',
            'platform' => 'iOS',
            'user_id' => null,
        ]);
    }

    public function test_404_and_healthcheck_routes_do_not_create_visitor_records(): void
    {
        $this->get('/halaman-tidak-ditemukan-404')->assertStatus(404);
        $this->get('/up')->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 0);
    }

    public function test_menu_links_to_visitor_page_are_present_on_welcome_and_navigation(): void
    {
        $this->get('/')
            ->assertStatus(200)
            ->assertSee(route('visitors.index'), false)
            ->assertSee('Catatan Pengunjung');

        $user = User::factory()->create();

        $this->actingAs($user)
            ->get('/dashboard')
            ->assertStatus(200)
            ->assertSee(route('visitors.index'), false)
            ->assertSee('Catatan Pengunjung');
    }

    public function test_authenticated_user_can_unlock_and_view_visitor_page_and_ajax_requests_reject_unauthorized(): void
    {
        config(['services.visitor_page.password' => 'rahasia-auth']);

        $this->get('/lihat/pengunjung', ['X-Livewire' => 'true'])
            ->assertStatus(403);

        $user = User::factory()->create(['name' => 'Admin Penguji']);

        $this->actingAs($user)
            ->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Password Halaman Pengunjung');

        $this->actingAs($user)
            ->post('/lihat/pengunjung', ['password' => 'rahasia-auth'])
            ->assertRedirect('/lihat/pengunjung');

        $this->actingAs($user)
            ->get('/lihat/pengunjung')
            ->assertStatus(200)
            ->assertSee('Catatan Pengunjung Global Website')
            ->assertSee('Kunci Halaman');
    }
}
