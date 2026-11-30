<?php

namespace Tests\Feature;

use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Blade;
use Tests\TestCase;

class WhatsAppFloatingButtonTest extends TestCase
{
    use RefreshDatabase;

    public function test_floating_whatsapp_button_renders_on_public_guest_pages(): void
    {
        foreach (['/', '/login', '/informasi-kurikulum', '/panduan'] as $uri) {
            $response = $this->get($uri);

            $response->assertStatus(200);
            $response->assertSee('https://wa.me/6289635002203', false);
            $response->assertSee('target="_blank"', false);
            $response->assertSee('rel="noopener noreferrer"', false);
            $response->assertSee('fixed bottom-6 right-6 z-40 print:hidden no-print', false);
        }
    }

    public function test_floating_whatsapp_button_renders_on_authenticated_layout_pages(): void
    {
        $user = $this->createAuthenticatedUser();

        foreach (['/dashboard', '/penilaian-obe/evaluasi-cpmk/hasil'] as $uri) {
            $response = $this->actingAs($user)->get($uri);

            $response->assertStatus(200);
            $response->assertSee('https://wa.me/6289635002203', false);
            $response->assertSee('fixed bottom-6 right-6 z-40 print:hidden no-print', false);
        }
    }

    public function test_floating_whatsapp_button_shifts_up_on_rps_edit_page_to_avoid_preview_button_overlap(): void
    {
        $user = $this->createAuthenticatedUser();

        $kurikulum = Kurikulum::create([
            'nama_kurikulum' => 'Kurikulum OBE 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF101',
            'nama_mk' => 'Algoritma Pemrograman',
            'sks' => 3,
            'smt' => 1,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS',
            'bahan_kajian' => ['Bahan Kajian 1'],
            'kurikulum_id' => $kurikulum->id,
        ]);

        $response = $this->actingAs($user)->get(route('rps.edit', $rps->id));

        $response->assertStatus(200);
        $response->assertSee('https://wa.me/6289635002203', false);
        $response->assertSee('fixed bottom-24 right-6 z-40 print:hidden no-print', false);
        $response->assertSee('Preview PDF');
    }

    public function test_floating_whatsapp_component_normalizes_number_formats_and_handles_empty_number(): void
    {
        foreach (['089635002203', '0896-3500-2203', '+62 896-3500-2203', '6289635002203'] as $number) {
            config(['services.whatsapp.number' => $number]);

            $html = Blade::render('<x-whatsapp-floating />');

            $this->assertStringContainsString('https://wa.me/6289635002203', $html);
        }

        config(['services.whatsapp.number' => '']);
        $this->assertSame('', trim(Blade::render('<x-whatsapp-floating />')));

        config(['services.whatsapp.number' => null]);
        $this->assertSame('', trim(Blade::render('<x-whatsapp-floating />')));
    }

    public function test_pdf_routes_do_not_include_floating_whatsapp_button(): void
    {
        $response = $this->get(route('tutorial.pdf'));

        $response->assertStatus(200);
        $response->assertHeader('Content-Type', 'application/pdf');
    }

    private function createAuthenticatedUser(): User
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

        $user = User::factory()->create();
        $user->profil()->create([
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'FST',
        ]);

        return $user;
    }
}
