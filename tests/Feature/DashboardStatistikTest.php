<?php

namespace Tests\Feature;

use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class DashboardStatistikTest extends TestCase
{
    use RefreshDatabase;

    public function test_dashboard_displays_sks_statistics_teori_and_praktik_with_4_elective_courses(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum OBE Informatika 2026',
            'is_aktif' => true,
        ]);

        $user = User::factory()->create();
        $user->profil()->create([
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'FST',
        ]);

        // Create 2 Wajib MataKuliah
        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'INF101',
            'nama_mk' => 'Algoritma & Pemrograman',
            'sks' => 4,
            'sks_teori' => 2,
            'sks_praktik' => 2,
            'smt' => 1,
            'is_pilihan' => false,
        ]);

        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'INF102',
            'nama_mk' => 'Struktur Data',
            'sks' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'smt' => 2,
            'is_pilihan' => false,
        ]);

        // Create Pilihan MataKuliah including preferred sample courses
        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'IK3211',
            'nama_mk' => 'Deep Learning (pilihan)',
            'sks' => 2,
            'sks_teori' => 1,
            'sks_praktik' => 1,
            'smt' => 6,
            'is_pilihan' => true,
        ]);

        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'IK3212',
            'nama_mk' => 'Sistem Pendukung Keputusan (pilihan)',
            'sks' => 2,
            'sks_teori' => 1,
            'sks_praktik' => 1,
            'smt' => 6,
            'is_pilihan' => true,
        ]);

        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'IK3210',
            'nama_mk' => 'Natural Language Processing (pilihan)',
            'sks' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'smt' => 5,
            'is_pilihan' => true,
        ]);

        MataKuliah::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
            'kode_mk' => 'IK3108',
            'nama_mk' => 'Computer Vision (Pilihan)',
            'sks' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'smt' => 5,
            'is_pilihan' => true,
        ]);

        $response = $this->actingAs($user)->get('/dashboard');

        $response->assertStatus(200);
        $response->assertSee('Distribusi SKS Teori &amp; Praktik', false);
        $response->assertSee('S1 Informatika');
        $response->assertSee('Deep Learning (pilihan)');
        $response->assertSee('Sistem Pendukung Keputusan (pilihan)');
        $response->assertSee('Natural Language Processing (pilihan)');
    }
}
