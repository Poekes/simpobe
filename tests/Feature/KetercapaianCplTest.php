<?php

namespace Tests\Feature;

use App\Livewire\KetercapaianCplManager;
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

class KetercapaianCplTest extends TestCase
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

    public function test_component_can_be_loaded(): void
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

        // 4. Setup User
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

        // Test Livewire component loads
        $component = Livewire::test(KetercapaianCplManager::class);
        $component->assertStatus(200);
        $component->assertSet('prodi_login', 'S1 Informatika');
    }

    public function test_user_can_download_ketercapaian_cpl_pdf(): void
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

        // 5. Setup Mahasiswa
        Mahasiswa::create([
            'nim' => '12345678',
            'nama' => 'Budi Santoso',
            'angkatan' => '2024',
            'prodi' => 'S1 Informatika',
            'status' => 'Aktif',
        ]);

        // 6. Setup User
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

        // 7. Request the PDF download route
        $response = $this->get(route('cpl.ketercapaian.pdf', [
            'angkatan' => '2024',
            'kurikulum_id' => $kurikulum->id,
        ]));

        $response->assertStatus(200);
        $response->assertHeader('Content-Type', 'application/pdf');
    }

    public function test_ketercapaian_cpl_filters_by_optional_kelas(): void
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
            ->test(KetercapaianCplManager::class)
            ->set('angkatan', '2024')
            ->call('cari')
            ->assertSee('Budi Kelas A')
            ->assertSee('Ani Kelas B')
            ->set('kelas', 'A')
            ->call('cari')
            ->assertSee('Budi Kelas A')
            ->assertDontSee('Ani Kelas B');
    }

    public function test_cpl_analysis_service_generates_correct_summary_and_details(): void
    {
        $cpl1 = (object) ['kode_cpl' => 'CPL-01', 'deskripsi_cpl' => 'Sikap & Etika'];
        $cpl2 = (object) ['kode_cpl' => 'CPL-02', 'deskripsi_cpl' => 'Pengetahuan Dasar'];

        $searchResults = [
            [
                'nim' => '2024001',
                'nama' => 'Budi',
                'cpl' => ['CPL-01' => 85.0, 'CPL-02' => 30.0],
            ],
            [
                'nim' => '2024002',
                'nama' => 'Siti',
                'cpl' => ['CPL-01' => 75.0, 'CPL-02' => 35.0],
            ],
        ];

        $service = new \App\Services\CplAnalysisService;
        $analysis = $service->generateAnalysis([$cpl1, $cpl2], $searchResults);

        $this->assertEquals(2, $analysis['summary']['total_mahasiswa']);
        $this->assertEquals(56.25, $analysis['summary']['rata_rata_keseluruhan']);
        $this->assertEquals('CPL-01', $analysis['summary']['cpl_tertinggi']['kode_cpl']);
        $this->assertEquals('CPL-02', $analysis['summary']['cpl_terendah']['kode_cpl']);
        $this->assertCount(2, $analysis['mhs_perlu_perhatian']);
        $this->assertNotEmpty($analysis['rencana_tindak_lanjut']);
    }
}
