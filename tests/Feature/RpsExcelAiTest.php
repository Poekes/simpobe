<?php

namespace Tests\Feature;

use App\Livewire\RpsManager;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Livewire\Livewire;
use OpenSpout\Common\Entity\Row;
use OpenSpout\Writer\XLSX\Writer;
use Tests\TestCase;

class RpsExcelAiTest extends TestCase
{
    use RefreshDatabase;

    public function test_can_generate_gemini_prompt_for_selected_course(): void
    {
        $user = User::factory()->create();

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF101',
            'nama_mk' => 'Algoritma & Pemrograman',
            'sks' => 3,
            'smt' => 1,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->call('generateGeminiPrompt')
            ->assertSet('showPromptModal', true)
            ->assertSeeInOrder([
                'Algoritma & Pemrograman',
                'INF101',
                'PATOKAN BOBOT PENILAIAN DARI METODE PENILAIAN KURIKULUM OBE',
                'Teknik_Dan_Kriteria_Penilaian',
                'Tabel 1: Rencana Pembelajaran Mingguan',
            ]);
    }

    public function test_generate_gemini_prompt_includes_ruang_and_multi_class_schedule(): void
    {
        $user = User::factory()->create();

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF102',
            'nama_mk' => 'Struktur Data',
            'sks' => 3,
            'smt' => 2,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        $testComponent = Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->set('startDate', '2026-09-01')
            ->set('classSchedules', [
                ['name' => 'A', 'day_offset' => 0, 'start_time' => '08:00', 'end_time' => '09:40', 'ruang' => 'Lab 101'],
                ['name' => 'B', 'day_offset' => 1, 'start_time' => '10:00', 'end_time' => '11:40', 'ruang' => 'Ruang 202'],
            ])
            ->call('generateGeminiPrompt');

        $prompt = $testComponent->get('generatedPrompt');

        $this->assertStringContainsString('Kelas A: Setiap Senin, Jam 08:00-09:40 (Lab 101)', $prompt);
        $this->assertStringContainsString('Kelas B: Setiap Selasa, Jam 10:00-11:40 (Ruang 202)', $prompt);
        $this->assertStringContainsString('PEMBUATAN WAKTU (TANGGAL, JAM, RUANGAN PERTEMUAN - 2 KELAS)', $prompt);
        $this->assertStringContainsString('Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101', $prompt);
        $this->assertStringContainsString('Kelas B: Selasa, 02-Sep-2026 (10:00-11:40) - Ruang 202', $prompt);
    }

    public function test_can_open_and_close_guide_modal(): void
    {
        $user = User::factory()->create();

        Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->assertSet('showGuideModal', false)
            ->call('openGuideModal')
            ->assertSet('showGuideModal', true)
            ->assertSee('Panduan Kerja: Bantu Isi RPS dengan AI & Excel (.xlsx)', false)
            ->call('closeGuideModal')
            ->assertSet('showGuideModal', false);
    }

    public function test_can_export_template_xlsx_for_selected_course(): void
    {
        $user = User::factory()->create();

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF102',
            'nama_mk' => 'Struktur Data',
            'sks' => 3,
            'smt' => 2,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->call('exportTemplateXlsx')
            ->assertFileDownloaded('Template_RPS_INF102.xlsx');
    }

    public function test_can_import_excel_file_and_populate_rps_data(): void
    {
        $user = User::factory()->create();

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF103',
            'nama_mk' => 'Pemrograman Web',
            'sks' => 3,
            'smt' => 3,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        // Generate temporary test XLSX file using OpenSpout
        $tempPath = sys_get_temp_dir().'/test_import_'.uniqid().'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempPath);

        // Sheet 1: Tabel 1 - Pembelajaran (Susunan Header Resmi dari Gambar User)
        $sheet1 = $writer->getCurrentSheet();
        $sheet1->setName('Tabel 1 - Pembelajaran');
        $writer->addRow(Row::fromValues(['No', 'Pertemuan', 'Waktu_Pelaksanaan', 'Kode_Sub_CPMK', 'Indikator_Penilaian', 'Teknik_Dan_Kriteria_Penilaian', 'Metode_Pembelajaran', 'Pengalaman_Belajar', 'Materi_Dan_Pustaka', 'Bobot_Persen', 'Dosen_Pengampu']));
        for ($i = 1; $i <= 16; $i++) {
            $writer->addRow(Row::fromValues([
                $i, $i, 'Kelas A: Senin, 01-Jan-2026 (08:00-09:40)', 'SUB-01', 'Indikator Pertemuan '.$i, 'Kehadiran / Presensi & Partisipasi', 'Kuliah & Praktikum', 'Pengalaman Belajar Pertemuan '.$i, 'Materi Pertemuan '.$i.' [P1]', '0.72%', $user->name,
            ]));
        }

        // Sheet 2: Tabel 2 - Rencana Tugas
        $sheet2 = $writer->addNewSheetAndMakeItCurrent();
        $sheet2->setName('Tabel 2 - Rencana Tugas');
        $writer->addRow(Row::fromValues(['No', 'Judul_Tugas', 'Kode_Sub_CPMK', 'Bentuk_Tugas', 'Deskripsi_Tugas', 'Jadwal_Pertemuan', 'Bobot_Persen']));
        $writer->addRow(Row::fromValues([1, 'Tugas 1 Web', 'SUB-01', 'Tugas Mandiri', 'Membuat Halaman HTML', 'Pertemuan 5', '15.00%']));

        $writer->close();

        $file = UploadedFile::fake()->createWithContent('test_import.xlsx', file_get_contents($tempPath));

        $component = new RpsManager;
        $component->kode_mk = $mk->kode_mk;
        $component->koordinator_id = $user->id;
        $component->file_import_rps = $file;
        $component->importRpsXlsx();

        $plans = $component->weeklyPlans;
        $tasks = $component->tasks;

        $this->assertNotEmpty($plans);
        $this->assertEquals('Kelas A: Senin, 01-Jan-2026 (08:00-09:40)', $plans[0]['waktu'] ?? null);
        $this->assertEquals('Materi Pertemuan 1', $plans[0]['pustaka']['materi'] ?? null);
        $this->assertEquals([0], $plans[0]['pustaka']['referensi_indices'] ?? null);
        $this->assertEquals('Pengalaman Belajar Pertemuan 1', $plans[0]['pengalaman_belajar'] ?? null);
        $this->assertEquals(0.72, $plans[0]['bobot'] ?? null);
        $this->assertEquals('Tugas 1 Web', $tasks[5]['tujuan'] ?? null);

        @unlink($tempPath);
    }

    public function test_uploading_file_import_rps_automatically_triggers_import(): void
    {
        $user = User::factory()->create();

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF104',
            'nama_mk' => 'Basis Data',
            'sks' => 3,
            'smt' => 2,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        $tempPath = sys_get_temp_dir().'/test_auto_import_'.uniqid().'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempPath);

        $sheet1 = $writer->getCurrentSheet();
        $sheet1->setName('Tabel 1 - Pembelajaran');
        $writer->addRow(Row::fromValues(['No', 'Pertemuan', 'Waktu_Pelaksanaan', 'Kode_Sub_CPMK', 'Indikator_Penilaian', 'Teknik_Dan_Kriteria_Penilaian', 'Metode_Pembelajaran', 'Pengalaman_Belajar', 'Materi_Dan_Pustaka', 'Bobot_Persen', 'Dosen_Pengampu']));
        for ($i = 1; $i <= 16; $i++) {
            $writer->addRow(Row::fromValues([
                $i, $i, 'Kelas A: Selasa, 02-Jan-2026 (10:00-11:40)', 'SUB-01', 'Indikator DB '.$i, 'Kehadiran / Presensi', 'Kuliah', 'Pengalaman DB '.$i, 'Materi DB '.$i, '1%', $user->name,
            ]));
        }

        $writer->close();

        $file = UploadedFile::fake()->createWithContent('test_auto_import.xlsx', file_get_contents($tempPath));

        Livewire::actingAs($user)
            ->test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->set('file_import_rps', $file)
            ->assertSee('Berhasil mengimpor data RPS');

        @unlink($tempPath);
    }

    public function test_export_template_xlsx_has_100_percent_bobot_and_valid_teknik_labels(): void
    {
        $user1 = User::factory()->create(['name' => 'Dr. Alpha']);
        $user2 = User::factory()->create(['name' => 'Dr. Beta']);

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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'INF105',
            'nama_mk' => 'Kecerdasan Buatan',
            'sks' => 3,
            'smt' => 4,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        $component = new RpsManager;
        $component->kode_mk = $mk->kode_mk;
        $component->koordinator_id = $user1->id;
        $component->pengampu_ids = [$user1->id, $user2->id];
        $response = $component->exportTemplateXlsx();

        $this->assertNotNull($response);
        $tempPath = $response->getFile()->getPathname();
        $this->assertFileExists($tempPath);

        // Import the exported template back
        $file = UploadedFile::fake()->createWithContent('exported_template.xlsx', file_get_contents($tempPath));
        $comp2 = new RpsManager;
        $comp2->kode_mk = $mk->kode_mk;
        $comp2->koordinator_id = $user1->id;
        $comp2->file_import_rps = $file;
        $comp2->importRpsXlsx();

        $plans = $comp2->weeklyPlans;
        $this->assertCount(16, $plans);

        // 1. Assert Total Bobot equals EXACTLY 100%
        $totalBobot = array_sum(array_column($plans, 'bobot'));
        $this->assertEquals(100.0, (float) $totalBobot);

        // 2. Assert Dosen assignment is block-based (Dosen 1 fulkan first, then Dosen 2)
        $this->assertEquals([$user1->id], $plans[0]['pengampu_ids']);
        $this->assertEquals([$user2->id], $plans[15]['pengampu_ids']);

        // 3. Assert all 16 meetings have checked assessment methods with valid keys
        foreach ($plans as $p) {
            $checkedMethods = array_filter($p['metode_penilaian'], fn ($m) => ! empty($m['checked']));
            $this->assertNotEmpty($checkedMethods, 'Meeting '.$p['pertemuan'].' should have at least 1 checked assessment method');
        }
    }

    public function test_can_import_multiple_assessment_techniques_per_meeting(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST']);
        $prodi = Prodi::create(['nama_prodi' => 'INF', 'kode_prodi' => 'INF', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'INF106', 'nama_mk' => 'Jaringan Komputer', 'sks' => 3, 'smt' => 3, 'kurikulum_id' => $kurikulum->id, 'prodi' => 'Informatika']);

        $tempPath = sys_get_temp_dir().'/test_multi_tech_'.uniqid().'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempPath);

        $sheet1 = $writer->getCurrentSheet();
        $sheet1->setName('Tabel 1 - Pembelajaran');
        $writer->addRow(Row::fromValues(['No', 'Pertemuan', 'Waktu_Pelaksanaan', 'Kode_Sub_CPMK', 'Indikator_Penilaian', 'Teknik_Dan_Kriteria_Penilaian', 'Metode_Pembelajaran', 'Pengalaman_Belajar', 'Materi_Dan_Pustaka', 'Bobot_Persen', 'Dosen_Pengampu']));

        // P1 has multiple techniques: "Kehadiran, Tugas"
        $writer->addRow(Row::fromValues([1, 1, 'Kelas A: Senin, 01-Jan-2026 (08:00-09:40)', 'SUB-01', 'Indikator 1', 'Kehadiran, Tugas', 'Kuliah', 'Diskusi', 'Materi 1', 5, $user->name]));
        for ($i = 2; $i <= 16; $i++) {
            $writer->addRow(Row::fromValues([$i, $i, 'Kelas A: Senin, 01-Jan-2026 (08:00-09:40)', 'SUB-01', 'Indikator '.$i, 'Tugas', 'Kuliah', 'Diskusi', 'Materi '.$i, 5, $user->name]));
        }
        $writer->close();

        $file = UploadedFile::fake()->createWithContent('test_multi_tech.xlsx', file_get_contents($tempPath));

        $comp = new RpsManager;
        $comp->kode_mk = $mk->kode_mk;
        $comp->koordinator_id = $user->id;
        $comp->file_import_rps = $file;
        $comp->importRpsXlsx();

        $plans = $comp->weeklyPlans;
        $p1Methods = $plans[0]['metode_penilaian'];

        // Verify that both Kehadiran/Keaktifan and Tugas are checked in Meeting 1
        $checkedKeys = array_keys(array_filter($p1Methods, fn ($m) => ! empty($m['checked'])));
        $this->assertCount(2, $checkedKeys);
        $this->assertStringContainsString('Tugas', implode(',', $checkedKeys));

        @unlink($tempPath);
    }

    public function test_kelengkapan_checks_relasi_capaian_and_details_materials(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST']);
        $prodi = Prodi::create(['nama_prodi' => 'INF', 'kode_prodi' => 'INF', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);

        $rps = \App\Models\Rps::create([
            'kode_mk' => 'INF999',
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi MK',
        ]);

        // Add details with materials
        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'pengampu_id' => $user->id,
            'pertemuan' => 1,
            'minggu' => 1,
            'waktu' => 'Kelas A: Senin (08:00-09:40)',
            'pustaka' => 'Konsep Dasar AI',
        ]);

        $comp = new \App\Livewire\RpsList;
        $comp->calculateKelengkapan($rps);
        $details = $comp->kelengkapanDetails;

        $this->assertTrue($details['bahanKajian'], 'Bahan Kajian should be marked complete via RpsDetail materials');
    }
}
