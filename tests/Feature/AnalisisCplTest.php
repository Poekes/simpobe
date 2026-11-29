<?php

namespace Tests\Feature;

use App\Livewire\AnalisisCplManager;
use App\Models\Cpl;
use App\Models\DosenProfil;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\Mahasiswa;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class AnalisisCplTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        \Illuminate\Support\Facades\DB::statement('PRAGMA foreign_keys = OFF;');
        \Illuminate\Support\Facades\DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS cpl_prodi_kode_cpl_unique ON cpl_prodi(kode_cpl);');
        \Illuminate\Support\Facades\DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS mata_kuliah_kode_mk_unique ON mata_kuliah(kode_mk);');
        \Illuminate\Support\Facades\DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS cpmk_kode_cpmk_unique ON cpmk(kode_cpmk);');
        \Illuminate\Support\Facades\DB::statement('CREATE UNIQUE INDEX IF NOT EXISTS sub_cpmk_kode_sub_cpmk_unique ON sub_cpmk(kode_sub_cpmk);');

        if (! \Illuminate\Support\Facades\Schema::hasTable('penilaian_komponens')) {
            \Illuminate\Support\Facades\Schema::create('penilaian_komponens', function ($table) {
                $table->id();
                $table->string('nim')->nullable();
                $table->string('kode_mk')->nullable();
                $table->unsignedBigInteger('user_id')->nullable();
                $table->string('smt')->nullable();
                $table->string('tahun_akademik')->nullable();
                $table->decimal('kehadiran', 5, 2)->default(0);
                $table->decimal('tugas', 5, 2)->default(0);
                $table->decimal('kuiz', 5, 2)->default(0);
                $table->decimal('praktik', 5, 2)->default(0);
                $table->decimal('uts', 5, 2)->default(0);
                $table->decimal('uas', 5, 2)->default(0);
                $table->decimal('nilai_mbkm', 5, 2)->default(0);
                $table->decimal('nilai_akhir', 5, 2)->default(0);
                $table->string('nilai_huruf')->nullable();
                $table->string('nik')->nullable();
                $table->string('dosen1')->nullable();
                $table->string('dosen2')->nullable();
                $table->string('dosen3')->nullable();
                $table->string('prodi')->nullable();
            });
        }
    }

    public function test_cpl_dropdown_lists_only_cpls_for_logged_in_user_prodi_and_active_kurikulum(): void
    {
        // 1. Setup Fakultas
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        // 2. Setup Prodi 1 (Informatika) and Prodi 2 (Sistem Informasi)
        $prodiInfo = Prodi::create([
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $prodiSI = Prodi::create([
            'nama_prodi' => 'S1 Sistem Informasi',
            'kode_prodi' => 'SI-S1',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // 3. Setup Kurikulum for both
        $kurikulumInfo = Kurikulum::create([
            'prodi_id' => $prodiInfo->id,
            'nama_kurikulum' => 'Kurikulum Informatika 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $kurikulumSI = Kurikulum::create([
            'prodi_id' => $prodiSI->id,
            'nama_kurikulum' => 'Kurikulum SI 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        // 4. Setup CPL for Informatika
        $cplInfo1 = new Cpl([
            'kode_cpl' => 'CPL-INF-01',
            'deskripsi_cpl' => 'Mampu mendesain perangkat lunak',
            'prodi' => 'S1 Informatika',
        ]);
        $cplInfo1->kurikulum_id = $kurikulumInfo->id;
        $cplInfo1->save();

        // Setup CPL for SI (which should NOT appear in dropdown for Informatika user)
        $cplSI1 = new Cpl([
            'kode_cpl' => 'CPL-SI-01',
            'deskripsi_cpl' => 'Mampu menganalisis sistem bisnis',
            'prodi' => 'S1 Sistem Informasi',
        ]);
        $cplSI1->kurikulum_id = $kurikulumSI->id;
        $cplSI1->save();

        // 5. Setup User Kaprodi Informatika
        $user = User::factory()->create([
            'role' => 'Kaprodi',
        ]);

        DosenProfil::create([
            'user_id' => $user->id,
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
        ]);

        $this->actingAs($user);

        // 6. Test Livewire component loading
        $component = Livewire::test(AnalisisCplManager::class);

        // Assert that prodi_login and kurikulumId are set correctly
        $component->assertSet('prodi_login', 'S1 Informatika');
        $component->assertSet('kurikulumId', $kurikulumInfo->id);

        // Assert that the list of CPL contains CPL-INF-01 and NOT CPL-SI-01
        $listCpl = $component->get('list_cpl');
        $this->assertCount(1, $listCpl);
        $this->assertEquals('CPL-INF-01', $listCpl[0]->kode_cpl);
    }

    public function test_user_can_download_cpl_analysis_pdf(): void
    {
        // 1. Setup Fakultas
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        // 2. Setup Prodi
        $prodi = Prodi::create([
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // 3. Setup Kurikulum
        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Informatika 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        // 4. Setup CPL
        $cpl = Cpl::create([
            'kode_cpl' => 'CPL-INF-01',
            'deskripsi_cpl' => 'Mampu mendesain perangkat lunak',
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 5. Setup Mata Kuliah
        $mk = \App\Models\MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'S1 Informatika',
        ]);

        \App\Models\Cpmk::create([
            'kode_cpmk' => 'CPMK-1',
            'deskripsi_cpmk' => 'Deskripsi CPMK 1',
            'kode_mk' => $mk->kode_mk,
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        \App\Models\SubCpmk::create([
            'kode_sub_cpmk' => 'SUB-CPMK-1',
            'deskripsi_sub_cpmk' => 'Deskripsi Sub CPMK 1',
            'uraian_sub_cpmk' => 'Uraian Sub CPMK 1',
            'materi_pembelajaran' => 'Materi 1',
            'kode_cpmk' => 'CPMK-1',
            'kode_mk' => $mk->kode_mk,
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 6. Setup Relasi Capaian
        \App\Models\RelasiCapaian::create([
            'kode_cpl' => 'CPL-INF-01',
            'kode_cpmk' => 'CPMK-1',
            'kode_sub_cpmk' => 'SUB-CPMK-1',
            'kode_mk' => $mk->kode_mk,
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 7. Setup Metode Penilaian
        \App\Models\MetodePenilaian::create([
            'kode_mk' => $mk->kode_mk,
            'kode_cpmk' => 'CPMK-1',
            'kode_sub_cpmk' => 'SUB-CPMK-1',
            'mbkm' => 10,
            'kehadiran' => 10,
            'tugas' => 20,
            'quiz' => 10,
            'uts' => 25,
            'uas' => 25,
            'praktik' => 0,
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 8. Setup Mahasiswa
        $mhs = \App\Models\Mahasiswa::create([
            'nim' => '12345678',
            'nama' => 'Budi Santoso',
            'angkatan' => '2024',
            'prodi' => 'S1 Informatika',
            'status' => 'Aktif',
        ]);

        // 9. Setup User Kaprodi
        $user = User::factory()->create([
            'role' => 'Kaprodi',
        ]);

        DosenProfil::create([
            'user_id' => $user->id,
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
        ]);

        $this->actingAs($user);

        // 10. Request the PDF download route
        $response = $this->get(route('cpl.analisis.pdf', [
            'angkatan' => '2024',
            'selected_cpl' => 'CPL-INF-01',
            'kurikulum_id' => $kurikulum->id,
        ]));

        $response->assertStatus(200);
        $response->assertHeader('Content-Type', 'application/pdf');
    }

    public function test_analisis_cpl_filters_by_optional_kelas(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $cpl = Cpl::create([
            'kode_cpl' => 'CPL-01',
            'deskripsi_cpl' => 'Deskripsi CPL 1',
            'prodi' => 'S1 Informatika',
            'kurikulum_id' => $kurikulum->id,
        ]);

        $user = User::factory()->create(['role' => 'Kaprodi']);
        DosenProfil::create([
            'user_id' => $user->id,
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
        ]);

        Mahasiswa::create([
            'nim' => '1001',
            'nama' => 'Budi Kelas A',
            'angkatan' => '2024',
            'prodi' => 'S1 Informatika',
            'kelas' => 'A',
        ]);

        Mahasiswa::create([
            'nim' => '1002',
            'nama' => 'Ani Kelas B',
            'angkatan' => '2024',
            'prodi' => 'S1 Informatika',
            'kelas' => 'B',
        ]);

        Livewire::actingAs($user)
            ->test(AnalisisCplManager::class)
            ->set('angkatan', '2024')
            ->set('selected_cpl', 'CPL-01')
            ->assertSee('Budi Kelas A')
            ->assertSee('Ani Kelas B')
            ->set('kelas', 'A')
            ->assertSee('Budi Kelas A')
            ->assertDontSee('Ani Kelas B');
    }

    public function test_generate_single_cpl_analysis_produces_valid_summary_and_cpmk_details(): void
    {
        $cpl = (object) ['kode_cpl' => 'CPL-01', 'deskripsi_cpl' => 'Kemampuan Pemrograman'];
        $komponenPenilaian = collect([]);
        $mahasiswaList = [
            [
                'nim' => '202401',
                'nama' => 'Mahasiswa A',
                'items' => [],
                'nilai_akhir' => '85.00',
                'predikat' => 'Tinggi',
            ],
            [
                'nim' => '202402',
                'nama' => 'Mahasiswa B',
                'items' => [],
                'nilai_akhir' => '35.00',
                'predikat' => 'Tidak Tercapai',
            ],
        ];

        $service = new \App\Services\CplAnalysisService;
        $analysis = $service->generateSingleCplAnalysis($cpl, $komponenPenilaian, $mahasiswaList);

        $this->assertEquals('CPL-01', $analysis['summary']['kode_cpl']);
        $this->assertEquals(60, $analysis['summary']['rata_rata']);
        $this->assertEquals(50, $analysis['summary']['tuntas_percent']);
        $this->assertCount(1, $analysis['mhs_remedi']);
        $this->assertEquals('202402', $analysis['mhs_remedi'][0]['nim']);
    }
}
