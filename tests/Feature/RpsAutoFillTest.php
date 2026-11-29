<?php

namespace Tests\Feature;

use App\Livewire\RpsManager;
use App\Models\Cpl;
use App\Models\Cpmk;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\SubCpmk;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Livewire\Livewire;
use Tests\TestCase;

class RpsAutoFillTest extends TestCase
{
    use RefreshDatabase;

    public function test_auto_fill_excludes_uts_from_meetings_9_to_15_and_uas_from_meetings_1_to_8(): void
    {
        try {
            DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS mata_kuliah_kode_mk_unique ON mata_kuliah(kode_mk);');
            DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS cpl_prodi_kode_cpl_unique ON cpl_prodi(kode_cpl);');
            DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS cpmk_kode_cpmk_unique ON cpmk(kode_cpmk);');
            DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS sub_cpmk_kode_sub_cpmk_unique ON sub_cpmk(kode_sub_cpmk);');
        } catch (\Throwable $e) {
        }

        $user = User::factory()->create(['name' => 'Dosen Test']);

        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $user->profil()->create([
            'nik' => '1234567890',
            'nama' => 'Dosen Test',
            'fakultas' => 'Fakultas Sains dan Teknologi',
            'prodi' => 'Informatika',
            'jabatan_struktural' => 'Kaprodi',
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK202',
            'nama_mk' => 'Algoritma dan Struktur Data',
            'sks' => 3,
            'smt' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        Cpl::create([
            'kode_cpl' => 'CPL-01',
            'deskripsi_cpl' => 'Deskripsi CPL 1',
            'prodi' => 'Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        Cpmk::create([
            'kode_cpmk' => 'CPMK-01',
            'deskripsi_cpmk' => 'Deskripsi CPMK 1',
            'prodi' => 'Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        Cpmk::create([
            'kode_cpmk' => 'CPMK-02',
            'deskripsi_cpmk' => 'Deskripsi CPMK 2',
            'prodi' => 'Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // Sub-CPMK 1: UTS only
        $sub1 = SubCpmk::create([
            'kode_sub_cpmk' => 'SUB-01',
            'uraian_sub_cpmk' => 'Kemampuan Pemahaman Dasar Algoritma',
            'materi_pembelajaran' => '<p>Konsep Dasar Algoritma</p>',
            'prodi' => 'Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // Sub-CPMK 2: UAS only
        $sub2 = SubCpmk::create([
            'kode_sub_cpmk' => 'SUB-02',
            'uraian_sub_cpmk' => 'Kemampuan Penerapan Graph dan Pohon',
            'materi_pembelajaran' => '<p>Graph dan Pohon Biner</p>',
            'prodi' => 'Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        DB::table('relasi_capaian')->insert([
            [
                'kode_mk' => $mk->kode_mk,
                'kode_cpl' => 'CPL-01',
                'kode_cpmk' => 'CPMK-01',
                'kode_sub_cpmk' => $sub1->kode_sub_cpmk,
                'prodi' => 'Informatika',
                'kurikulum_id' => $kurikulum->id,
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'kode_mk' => $mk->kode_mk,
                'kode_cpl' => 'CPL-01',
                'kode_cpmk' => 'CPMK-02',
                'kode_sub_cpmk' => $sub2->kode_sub_cpmk,
                'prodi' => 'Informatika',
                'kurikulum_id' => $kurikulum->id,
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);

        DB::table('metode_penilaian')->insert([
            [
                'kode_mk' => $mk->kode_mk,
                'kode_cpmk' => 'CPMK-01',
                'kode_sub_cpmk' => 'SUB-01',
                'prodi' => 'Informatika',
                'kurikulum_id' => $kurikulum->id,
                'uts' => 25,
                'uas' => 0,
                'tugas' => 15,
                'quiz' => 10,
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'kode_mk' => $mk->kode_mk,
                'kode_cpmk' => 'CPMK-02',
                'kode_sub_cpmk' => 'SUB-02',
                'prodi' => 'Informatika',
                'kurikulum_id' => $kurikulum->id,
                'uts' => 0,
                'uas' => 25,
                'tugas' => 15,
                'quiz' => 10,
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->set('startDate', '2026-09-01')
            ->set('isiDummy', true);

        $weeklyPlans = $component->get('weeklyPlans');

        $this->assertCount(16, $weeklyPlans);

        // Check meetings 1 to 8:
        for ($i = 1; $i <= 8; $i++) {
            $plan = $weeklyPlans[$i - 1];
            $subCodes = $plan['sub_cpmk'] ?? [];
            $mpMap = $plan['metode_penilaian'] ?? [];

            // Meetings 1-8 should NOT contain SUB-02 (which has UAS)
            $this->assertNotContains('SUB-02', $subCodes, "Meeting {$i} should not contain SUB-02 (UAS sub-cpmk).");

            // Meetings 1-8 should NOT have UAS checked
            $uasChecked = ! empty($mpMap['UAS']['checked']) || ! empty($mpMap['Evaluasi 2']['checked']);
            $this->assertFalse($uasChecked, "Meeting {$i} should not have UAS checked.");
        }

        // Check meetings 9 to 15:
        for ($i = 9; $i <= 15; $i++) {
            $plan = $weeklyPlans[$i - 1];
            $subCodes = $plan['sub_cpmk'] ?? [];
            $mpMap = $plan['metode_penilaian'] ?? [];

            // Meetings 9-15 should NOT contain SUB-01 (which has UTS)
            $this->assertNotContains('SUB-01', $subCodes, "Meeting {$i} should not contain SUB-01 (UTS sub-cpmk).");

            // Meetings 9-15 should NOT have UTS checked
            $utsChecked = ! empty($mpMap['UTS']['checked']) || ! empty($mpMap['Evaluasi 1']['checked']);
            $this->assertFalse($utsChecked, "Meeting {$i} should not have UTS checked.");
        }

        // Check meeting 16 (UAS):
        $plan16 = $weeklyPlans[15];
        $this->assertNotContains('SUB-01', $plan16['sub_cpmk'] ?? []);
    }
}
