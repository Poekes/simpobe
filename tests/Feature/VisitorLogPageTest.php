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
            'first_visited_at' => now('Asia/Jakarta')->subDays(5)->setTime(10, 0)->utc(),
        ]);

        WebsiteVisitor::factory()->create([
            'user_id' => null,
            'user_name' => null,
            'user_role' => 'Guest',
            'device_type' => 'Mobile',
            'browser' => 'Safari',
            'platform' => 'iOS',
            'ip_address' => '172.16.0.5',
            'first_visited_at' => now('Asia/Jakarta')->setTime(12, 0)->utc(),
        ]);

        session([
            EnsureVisitorPagePassword::SESSION_KEY => EnsureVisitorPagePassword::expectedToken(),
        ]);

        $todayJakarta = now('Asia/Jakarta')->format('Y-m-d');
        $fiveDaysAgoJakarta = now('Asia/Jakarta')->subDays(5)->format('Y-m-d');

        Livewire::test(VisitorLogViewer::class)
            ->assertStatus(200)
            ->assertSee('Budi Santoso')
            ->assertSee('Tamu / Guest')
            ->assertDontSee('w-9 h-9 rounded-full', false)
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
            ->assertDontSee('172.16.0.5')
            ->call('resetFilters')
            ->assertSee('Budi Santoso')
            ->assertSee('172.16.0.5')
            ->set('dateFrom', $todayJakarta)
            ->set('dateTo', $todayJakarta)
            ->assertSee('172.16.0.5')
            ->assertDontSee('Budi Santoso')
            ->set('dateFrom', $fiveDaysAgoJakarta)
            ->set('dateTo', $fiveDaysAgoJakarta)
            ->assertSee('Budi Santoso')
            ->assertDontSee('172.16.0.5');
    }

    public function test_global_website_tracking_ignores_refreshes_and_keeps_one_row_per_device_storage(): void
    {
        $chromeUa = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';

        $firstResponse = $this->get('/', ['User-Agent' => $chromeUa]);
        $firstResponse->assertStatus(200);
        $firstResponse->assertCookie(TrackUserAccess::DEVICE_COOKIE_NAME);

        $this->assertDatabaseCount('website_visitors', 1);

        $visitor = WebsiteVisitor::firstOrFail();
        $this->assertSame(1, $visitor->visit_count);

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $visitor->device_token)
            ->withSession([TrackUserAccess::SESSION_VISITOR_TOKEN_KEY => $visitor->device_token])
            ->get('/', ['User-Agent' => $chromeUa])
            ->assertStatus(200);

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $visitor->device_token)
            ->withSession([TrackUserAccess::SESSION_VISITOR_TOKEN_KEY => $visitor->device_token])
            ->get('/informasi-kurikulum', ['User-Agent' => $chromeUa])
            ->assertStatus(200);

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $visitor->device_token)
            ->withSession([TrackUserAccess::SESSION_VISITOR_TOKEN_KEY => $visitor->device_token])
            ->get('/panduan', ['User-Agent' => $chromeUa])
            ->assertStatus(200);

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $visitor->device_token)
            ->withServerVariables(['REMOTE_ADDR' => '10.99.88.77'])
            ->get('/login', ['User-Agent' => $chromeUa])
            ->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 1);

        $visitor->refresh();
        $this->assertSame(1, $visitor->visit_count);
        $this->assertSame('Desktop', $visitor->device_type);
        $this->assertSame('Chrome', $visitor->browser);
        $this->assertSame('Windows', $visitor->platform);
        $this->assertSame(url('/'), (string) $visitor->first_url);
    }

    public function test_clearing_browser_storage_and_cookies_records_new_visitor_even_with_same_ip_and_user_agent(): void
    {
        $chromeUa = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0.0.0';

        $this->get('/', ['User-Agent' => $chromeUa])->assertStatus(200);
        $this->assertDatabaseCount('website_visitors', 1);

        $this->get('/', ['User-Agent' => $chromeUa])->assertStatus(200);
        $this->assertDatabaseCount('website_visitors', 2);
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

        $this->get('/', ['User-Agent' => $desktopUa])->assertStatus(200);
        $this->assertDatabaseCount('website_visitors', 1);

        $desktopVisitor = WebsiteVisitor::firstOrFail();

        $this->actingAs($user)
            ->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, $desktopVisitor->device_token)
            ->withSession([TrackUserAccess::SESSION_VISITOR_TOKEN_KEY => $desktopVisitor->device_token])
            ->get('/dashboard', ['User-Agent' => $desktopUa])
            ->assertStatus(200);

        $this->assertDatabaseCount('website_visitors', 1);

        $desktopVisitor->refresh();
        $this->assertSame(1, $desktopVisitor->visit_count);
        $this->assertSame($user->id, $desktopVisitor->user_id);
        $this->assertSame('Dosen Informatika', $desktopVisitor->user_name);
        $this->assertSame('S1 Informatika', $desktopVisitor->prodi);
        $this->assertSame('Firefox', $desktopVisitor->browser);

        $this->app['auth']->forgetGuards();
        $this->flushSession();

        $this->withCookie(TrackUserAccess::DEVICE_COOKIE_NAME, '')
            ->get('/informasi-kurikulum', ['User-Agent' => $mobileUa])
            ->assertStatus(200);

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
            ->assertSee('Catatan Pengunjung Website')
            ->assertSee('Daftar Perangkat Pengunjung Global')
            ->assertSee('Kunci Halaman');
    }
}
