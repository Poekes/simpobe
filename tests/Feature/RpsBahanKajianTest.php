<?php

namespace Tests\Feature;

use App\Livewire\RpsManager;
use App\Models\BahanKajian;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class RpsBahanKajianTest extends TestCase
{
    use RefreshDatabase;

    public function test_rps_create_populates_bahan_kajian_from_bk_mk_for_d3_keperawatan(): void
    {
        \Illuminate\Support\Facades\DB::connection()->getPdo()->exec('PRAGMA foreign_keys = OFF;');
        $user = User::factory()->create(['role' => 'Dosen']);

        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'D3 Keperawatan',
            'kode_prodi' => 'D3KEP',
            'jenjang' => 'D3',
            'fakultas_id' => $fakultas->id,
        ]);

        $user->profil()->create([
            'prodi' => 'D3 Keperawatan',
            'fakultas' => 'Fakultas Kesehatan',
            'nidn' => '1234567890',
            'nik' => '1234567890',
            'nama_lengkap' => 'Dosen D3 Keperawatan',
            'gender' => 'L',
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum OBE D3 Keperawatan',
            'tahun' => 2024,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'KEP101',
            'nama_mk' => 'Keperawatan Dasar',
            'sks' => 3,
            'smt' => 1,
            'prodi' => 'D3 Keperawatan',
            'kurikulum_id' => $kurikulum->id,
        ]);

        $bk1 = BahanKajian::create([
            'kurikulum_id' => $kurikulum->id,
            'kode_bk' => 'BK-KEP-01',
            'bahan_kajian' => 'Konsep Dasar Keperawatan',
            'deskripsi' => 'Deskripsi KEK-01',
            'knowledge_area' => 'Nursing',
            'prodi' => 'D3 Keperawatan',
        ]);

        $bk2 = BahanKajian::create([
            'kurikulum_id' => $kurikulum->id,
            'kode_bk' => 'BK-KEP-02',
            'bahan_kajian' => 'Etika dan Hukum Keperawatan',
            'deskripsi' => 'Deskripsi KEK-02',
            'knowledge_area' => 'Nursing Ethics',
            'prodi' => 'D3 Keperawatan',
        ]);

        \Illuminate\Support\Facades\DB::table('bk_mk')->insert([
            'kurikulum_id' => $kurikulum->id,
            'kode_mk' => 'KEP101',
            'kode_bk' => 'BK-KEP-01',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        \Illuminate\Support\Facades\DB::table('bk_mk')->insert([
            'kurikulum_id' => $kurikulum->id,
            'kode_mk' => 'KEP101',
            'kode_bk' => 'BK-KEP-02',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        $component = Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->call('selectMk', 'KEP101', 'Keperawatan Dasar');

        $component->assertSet('bahan_kajian', [
            'Konsep Dasar Keperawatan',
            'Etika dan Hukum Keperawatan',
        ]);
    }
}
