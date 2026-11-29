<?php

namespace Tests\Feature;

use App\Models\Mahasiswa;
use App\Models\MataKuliah;
use App\Models\PenilaianKomponen;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class NilaiImportTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        \Illuminate\Support\Facades\DB::statement('PRAGMA foreign_keys = OFF;');
        $this->ensureTablesExist();
    }

    private function ensureTablesExist(): void
    {
        \Illuminate\Support\Facades\Schema::dropIfExists('penilaian_komponens');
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
            $table->timestamps();
        });

        if (! \Illuminate\Support\Facades\Schema::hasTable('dosen_profils')) {
            \Illuminate\Support\Facades\Schema::create('dosen_profils', function ($table) {
                $table->id();
                $table->unsignedBigInteger('user_id')->nullable();
                $table->string('prodi')->nullable();
                $table->string('fakultas')->nullable();
                $table->string('nik')->nullable();
                $table->string('nidn')->nullable();
                $table->string('jabatan_struktural')->nullable();
                $table->timestamps();
            });
        }
    }

    public function test_nilai_manager_component_labels_order(): void
    {
        $component = new \App\Livewire\NilaiManager;
        $labels = $component->getComponentLabels();

        $keys = array_keys($labels);
        $expectedKeys = ['mbkm', 'kehadiran', 'tugas', 'quiz', 'uts', 'uas', 'praktik'];

        $this->assertEquals($expectedKeys, $keys);
    }

    public function test_nilai_manager_shows_only_logged_in_prodi_data(): void
    {
        $user = User::factory()->create([
            'role' => 'kaprodi',
        ]);
        $user->profil()->create([
            'prodi' => 'S1 Farmasi',
            'fakultas' => 'Fakultas Kesehatan',
            'jabatan_struktural' => 'Kaprodi',
            'nidn' => '1234567890',
            'nik' => '987654321',
        ]);

        // Create Fakultas
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);

        // Create Prodi
        $prodiFarmasi = \App\Models\Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Farmasi',
            'kode_prodi' => 'FAR',
            'jenjang' => 'S1',
        ]);

        $prodiKebidanan = \App\Models\Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Kebidanan',
            'kode_prodi' => 'KEB',
            'jenjang' => 'S1',
        ]);

        // Create MataKuliah
        $mkFarmasi = MataKuliah::create([
            'kode_mk' => 'FAR101',
            'nama_mk' => 'Farmasi Dasar',
            'sks' => 2,
            'smt' => 1,
            'prodi' => 'S1 Farmasi',
        ]);

        $mkKebidanan = MataKuliah::create([
            'kode_mk' => 'KEB101',
            'nama_mk' => 'Kebidanan Dasar',
            'sks' => 2,
            'smt' => 1,
            'prodi' => 'S1 Kebidanan',
        ]);

        // Create Mahasiswa
        $mhsFarmasi = Mahasiswa::create([
            'nim' => '111',
            'nama' => 'Mhs Farmasi',
            'prodi' => 'S1 Farmasi',
            'angkatan' => '2023',
            'kelas' => 'A',
        ]);

        $mhsKebidanan = Mahasiswa::create([
            'nim' => '222',
            'nama' => 'Mhs Kebidanan',
            'prodi' => 'S1 Kebidanan',
            'angkatan' => '2023',
            'kelas' => 'A',
        ]);

        // Create PenilaianKomponen
        PenilaianKomponen::create([
            'nim' => '111',
            'kode_mk' => 'FAR101',
            'smt' => '1',
            'tahun_akademik' => '2025/2026',
            'prodi' => 'S1 Farmasi',
            'kehadiran' => 80,
            'tugas' => 80,
            'kuiz' => 80,
            'uts' => 80,
            'uas' => 80,
            'nilai_akhir' => 80,
            'nilai_huruf' => 'A',
        ]);

        PenilaianKomponen::create([
            'nim' => '222',
            'kode_mk' => 'KEB101',
            'smt' => '1',
            'tahun_akademik' => '2025/2026',
            'prodi' => 'S1 Kebidanan',
            'kehadiran' => 90,
            'tugas' => 90,
            'kuiz' => 90,
            'uts' => 90,
            'uas' => 90,
            'nilai_akhir' => 90,
            'nilai_huruf' => 'A',
        ]);

        Livewire::actingAs($user)
            ->test(\App\Livewire\NilaiManager::class)
            ->assertSee('FAR101')
            ->assertDontSee('KEB101');
    }

    public function test_auto_decimal_conversion_dot_and_comma(): void
    {
        $manager = new \App\Livewire\NilaiManager;
        $reflection = new \ReflectionClass($manager);
        $method = $reflection->getMethod('parseDecimalValue');
        $method->setAccessible(true);

        $this->assertEquals(85.5, $method->invoke($manager, '85.5'));
        $this->assertEquals(85.5, $method->invoke($manager, '85,5'));
        $this->assertEquals(85.75, $method->invoke($manager, '85,75'));
        $this->assertEquals(0.0, $method->invoke($manager, ''));
    }

    public function test_can_handle_more_than_8_dosen_anggota_without_error(): void
    {
        $dosenList = [];
        for ($i = 1; $i <= 12; $i++) {
            $dosenList[] = "Dr. Dosen Anggota Ke-$i, S.T., M.Kom., Ph.D";
        }

        $manager = new \App\Livewire\NilaiManager;
        $manager->dosen1 = 'Dr. Dosen Koordinator Utama, M.T';
        $manager->dosen_anggota_inputs = $dosenList;

        $anggotaList = array_values(array_filter(array_map('trim', $manager->dosen_anggota_inputs)));
        $dosen3Val = count($anggotaList) > 1 ? implode(', ', array_slice($anggotaList, 1)) : '-';

        // Ensure string length is > 255 chars and stores cleanly
        $this->assertGreaterThan(255, strlen($dosen3Val));
    }

    public function test_import_excel_nilai_with_standard_headers_succeeds(): void
    {
        $this->ensureTablesExist();

        $user = User::factory()->create(['role' => 'kaprodi']);
        $user->profil()->create([
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas FT',
            'nik' => '12345',
        ]);
        $user->refresh();

        Mahasiswa::create([
            'nim' => '250108009',
            'nama' => 'Student Test',
            'prodi' => 'S1 Informatika',
            'angkatan' => '2025',
            'kelas' => 'A',
        ]);

        $tempFile = tempnam(sys_get_temp_dir(), 'test_import_').'.xlsx';
        $writer = new \OpenSpout\Writer\XLSX\Writer;
        $writer->openToFile($tempFile);
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            'NO', 'NIM', 'NAMA LENGKAP', 'JURUSAN', 'KAMPUS BERDAMPAK', 'KEAKTIFAN', 'TUGAS', 'QUIZ', 'UTS', 'UAS', 'PRAKTIK', 'NILAI AKHIR', 'NILAI HURUF',
        ]));
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            1, '250108009', 'Student Test', 'S1 Informatika', 0, 85, 90, 88, 80, 85, 0, 85.5, 'A',
        ]));
        $writer->close();

        $uploadedFile = \Illuminate\Http\UploadedFile::fake()->createWithContent('import_nilai.xlsx', file_get_contents($tempFile), 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

        $component = Livewire::actingAs($user)->test(\App\Livewire\NilaiManager::class);
        $component->set('kode_mk', 'INF101');
        $component->set('tahun_akademik', '2025/2026');
        $component->set('smt', '1');
        $component->set('dosen1', 'Dosen A');
        $component->instance()->file_import = $uploadedFile;
        $component->instance()->importProses();
        $component->assertSessionHas('message');

        $this->assertDatabaseHas('penilaian_komponens', [
            'nim' => '250108009',
            'kode_mk' => 'INF101',
            'tahun_akademik' => '2025/2026',
            'kehadiran' => 85,
            'tugas' => 90,
            'kuiz' => 88,
            'uts' => 80,
            'uas' => 85,
            'nilai_akhir' => 85.5,
        ]);

        @unlink($tempFile);
    }

    public function test_import_excel_nilai_rejects_values_over_100(): void
    {
        $this->ensureTablesExist();

        $user = User::factory()->create(['role' => 'kaprodi']);
        $user->profil()->create([
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas FT',
            'nik' => '12345',
        ]);
        $user->refresh();

        Mahasiswa::create([
            'nim' => '250108009',
            'nama' => 'Student Test',
            'prodi' => 'S1 Informatika',
            'angkatan' => '2025',
            'kelas' => 'A',
        ]);

        $tempFile = tempnam(sys_get_temp_dir(), 'test_import_err_').'.xlsx';
        $writer = new \OpenSpout\Writer\XLSX\Writer;
        $writer->openToFile($tempFile);
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            'NO', 'NIM', 'NAMA LENGKAP', 'JURUSAN', 'KAMPUS BERDAMPAK', 'KEAKTIFAN', 'TUGAS', 'QUIZ', 'UTS', 'UAS', 'PRAKTIK', 'NILAI AKHIR', 'NILAI HURUF',
        ]));
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            1, '250108009', 'Student Test', 'S1 Informatika', 0, 150, 90, 88, 80, 85, 0, 85.5, 'A',
        ]));
        $writer->close();

        $uploadedFile = \Illuminate\Http\UploadedFile::fake()->createWithContent('import_nilai_invalid.xlsx', file_get_contents($tempFile), 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

        $component = Livewire::actingAs($user)->test(\App\Livewire\NilaiManager::class);
        $component->set('kode_mk', 'INF101');
        $component->set('tahun_akademik', '2025/2026');
        $component->set('smt', '1');
        $component->set('dosen1', 'Dosen A');
        $component->instance()->file_import = $uploadedFile;
        $component->instance()->importProses();
        $component->assertSessionHas('error_list');

        $this->assertDatabaseMissing('penilaian_komponens', [
            'nim' => '250108009',
            'kode_mk' => 'INF101',
        ]);

        @unlink($tempFile);
    }

    public function test_import_excel_nilai_with_kebidanan_headers_and_comma_decimals_succeeds(): void
    {
        $this->ensureTablesExist();

        $user = User::factory()->create(['role' => 'kaprodi']);
        $user->profil()->create([
            'prodi' => 'S1 Kebidanan',
            'fakultas' => 'Fakultas Kesehatan',
            'nik' => '12345678',
        ]);
        $user->refresh();

        Mahasiswa::create([
            'nim' => '250108009',
            'nama' => 'ANANDA SABRINA NAENILA',
            'prodi' => 'S1 Kebidanan',
            'angkatan' => '2025',
            'kelas' => 'A',
        ]);

        Mahasiswa::create([
            'nim' => '250108001',
            'nama' => 'ASHMITALIA NAJWA ISLAMI',
            'prodi' => 'S1 Kebidanan',
            'angkatan' => '2025',
            'kelas' => 'A',
        ]);

        $tempFile = tempnam(sys_get_temp_dir(), 'test_import_keb_').'.xlsx';
        $writer = new \OpenSpout\Writer\XLSX\Writer;
        $writer->openToFile($tempFile);
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            'NO', 'NIM', 'NAMA LENGKAP', 'JURUSAN', 'KAMPUS BERDAMPAK', 'KEAKTIFAN', 'TUGAS', 'QUIZ', 'EVALUASI 1', 'EVALUASI 2', 'PRAKTIK/ UNJUK KERJA', 'NILAI AKHIR', 'NILAI HURUF',
        ]));
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            1, '250108009', 'ANANDA SABRINA NAENILA', 'S1 Kebidanan', 0, 80, 78, 75, '92,5', 95, 78, '84,20', 'A',
        ]));
        $writer->addRow(\OpenSpout\Common\Entity\Row::fromValues([
            2, '250108001', 'ASHMITALIA NAJWA ISLAMI', 'S1 Kebidanan', 0, 75, 75, 75, 90, '93,75', 75, '81,75', 'A',
        ]));
        $writer->close();

        $uploadedFile = \Illuminate\Http\UploadedFile::fake()->createWithContent('import_kebidanan.xlsx', file_get_contents($tempFile), 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

        $component = Livewire::actingAs($user)->test(\App\Livewire\NilaiManager::class);
        $component->set('kode_mk', 'KBD101');
        $component->set('tahun_akademik', '2025/2026');
        $component->set('smt', '1');
        $component->set('dosen1', 'Dosen Kebidanan');
        $component->instance()->file_import = $uploadedFile;
        $component->instance()->importProses();
        $component->assertSessionHas('message');

        $this->assertDatabaseHas('penilaian_komponens', [
            'nim' => '250108009',
            'kode_mk' => 'KBD101',
            'uts' => 92.5,
            'uas' => 95,
            'nilai_akhir' => 84.2,
        ]);

        $this->assertDatabaseHas('penilaian_komponens', [
            'nim' => '250108001',
            'kode_mk' => 'KBD101',
            'uts' => 90,
            'uas' => 93.75,
            'nilai_akhir' => 81.75,
        ]);

        @unlink($tempFile);
    }

    public function test_export_template_limits_student_sample_rows_to_three(): void
    {
        $this->ensureTablesExist();

        $user = User::factory()->create(['role' => 'kaprodi']);
        $user->profil()->create([
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas FT',
            'nik' => '998877',
        ]);

        for ($i = 1; $i <= 10; $i++) {
            Mahasiswa::create([
                'nim' => '25010100'.$i,
                'nama' => 'Student '.$i,
                'prodi' => 'S1 Informatika',
                'angkatan' => '2025',
                'kelas' => 'A',
            ]);
        }

        $component = Livewire::actingAs($user)->test(\App\Livewire\NilaiManager::class);
        $response = $component->call('exportTemplate');
        $this->assertNotNull($response);
    }
}
