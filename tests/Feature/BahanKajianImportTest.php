<?php

namespace Tests\Feature;

use App\Livewire\BahanKajianManager;
use App\Models\BahanKajian;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Livewire\Livewire;
use OpenSpout\Common\Entity\Row;
use OpenSpout\Writer\XLSX\Writer;
use Tests\TestCase;

class BahanKajianImportTest extends TestCase
{
    use RefreshDatabase;

    public function test_bahan_kajian_import_processes_correctly(): void
    {
        // 1. Setup Fakultas & Prodi
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // 2. Setup Kurikulum
        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        // 3. Setup User
        $user = User::factory()->create([
            'role' => 'Kaprodi',
        ]);
        $user->profil()->create([
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
            'nidn' => '1234567890',
            'nik' => '1234567890',
            'nama_lengkap' => 'Kaprodi Test',
            'gender' => 'L',
        ]);

        $this->actingAs($user);

        // 4. Create dummy Excel file
        $tempFilePath = tempnam(sys_get_temp_dir(), 'import_bk').'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempFilePath);

        // Header Row
        $writer->addRow(Row::fromValues([
            'id',
            'kode_bk',
            'bahan_kajian',
            'deskripsi',
            'referensi',
            'knowledge_area',
            'prodi',
        ]));

        // Data Row 1 (prodi filled)
        $writer->addRow(Row::fromValues([
            '',
            'BK-001',
            'Pemrograman Lanjut',
            'Belajar pemrograman OOP',
            'Buku OOP Java',
            'Software Engineering',
            'S1 Informatika',
        ]));

        // Data Row 2 (prodi empty - should fallback to $this->prodi)
        $writer->addRow(Row::fromValues([
            '',
            'BK-002',
            'Basis Data',
            'Belajar SQL dan NoSQL',
            'Buku Basis Data',
            'Information Management',
            '',
        ]));

        $writer->close();

        // 5. Run Livewire import
        $file = UploadedFile::fake()->createWithContent('import_bk.xlsx', file_get_contents($tempFilePath), 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

        $component = Livewire::test(BahanKajianManager::class);
        $component->instance()->file_import = $file;
        $component->instance()->importProses();
        $component->assertHasNoErrors()
            ->assertSet('confirmingImport', false);

        // 6. Assert database contents
        $bk1 = BahanKajian::where('kode_bk', 'BK-001')->first();
        $this->assertNotNull($bk1);
        $this->assertEquals('Pemrograman Lanjut', $bk1->bahan_kajian);
        $this->assertEquals('Belajar pemrograman OOP', $bk1->deskripsi);
        $this->assertEquals('Buku OOP Java', $bk1->referensi);
        $this->assertEquals('Software Engineering', $bk1->knowledge_area);
        $this->assertEquals('S1 Informatika', $bk1->prodi);
        $this->assertEquals($kurikulum->id, $bk1->kurikulum_id);

        $bk2 = BahanKajian::where('kode_bk', 'BK-002')->first();
        $this->assertNotNull($bk2);
        $this->assertEquals('Basis Data', $bk2->bahan_kajian);
        $this->assertEquals('Belajar SQL dan NoSQL', $bk2->deskripsi);
        $this->assertEquals('Buku Basis Data', $bk2->referensi);
        $this->assertEquals('Information Management', $bk2->knowledge_area);
        $this->assertEquals('S1 Informatika', $bk2->prodi); // fell back to user's prodi
        $this->assertEquals($kurikulum->id, $bk2->kurikulum_id);

        // Clean up temp file
        @unlink($tempFilePath);
    }

    public function test_bahan_kajian_import_updates_existing_record_without_duplicate_key_error(): void
    {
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

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum D3 Kep',
            'tahun' => 2024,
            'is_aktif' => true,
        ]);

        $user = User::factory()->create(['role' => 'Kaprodi']);
        $user->profil()->create([
            'prodi' => 'D3 Keperawatan',
            'fakultas' => 'Fakultas Kesehatan',
            'nidn' => '999888777',
            'nik' => '999888777',
            'nama_lengkap' => 'Kaprodi D3',
            'gender' => 'P',
        ]);

        // Pre-create BK264 with NULL prodi
        $existingBk = BahanKajian::create([
            'kurikulum_id' => $kurikulum->id,
            'kode_bk' => 'BK264',
            'bahan_kajian' => 'Asuhan lama',
            'deskripsi' => 'Deskripsi lama',
            'knowledge_area' => '-',
            'referensi' => '-',
            'prodi' => null,
        ]);

        $this->actingAs($user);

        $tempFilePath = tempnam(sys_get_temp_dir(), 'import_bk_update').'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempFilePath);

        $writer->addRow(Row::fromValues([
            'id', 'kode_bk', 'bahan_kajian', 'deskripsi', 'referensi', 'knowledge_area', 'prodi',
        ]));
        $writer->addRow(Row::fromValues([
            '',
            'BK264',
            'Asuhan keperawatan baru',
            'Deskripsi baru',
            'Ref baru',
            'Area baru',
            'D3 Keperawatan',
        ]));
        $writer->close();

        $file = UploadedFile::fake()->createWithContent('import_bk_update.xlsx', file_get_contents($tempFilePath), 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

        $component = Livewire::test(BahanKajianManager::class);
        $component->instance()->file_import = $file;
        $component->instance()->importProses();

        $component->assertHasNoErrors()
            ->assertSet('confirmingImport', false);

        $updatedBk = BahanKajian::where('kurikulum_id', $kurikulum->id)->where('kode_bk', 'BK264')->first();
        $this->assertNotNull($updatedBk);
        $this->assertEquals($existingBk->id, $updatedBk->id);
        $this->assertEquals('Asuhan keperawatan baru', $updatedBk->bahan_kajian);
        $this->assertEquals('D3 Keperawatan', $updatedBk->prodi);

        @unlink($tempFilePath);
    }

    public function test_bahan_kajian_save_modal_updates_existing_code_without_unique_constraint_violation(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'D3 Keperawatan',
            'kode_prodi' => 'DKP',
            'jenjang' => 'D3',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $user = User::factory()->create(['role' => 'Kaprodi']);
        $user->profil()->create([
            'prodi' => 'D3 Keperawatan',
            'fakultas' => 'Fakultas Kesehatan',
            'nidn' => '9988776655',
            'nik' => '9988776655',
            'nama_lengkap' => 'Kaprodi Keperawatan',
            'gender' => 'P',
        ]);
        $this->actingAs($user);

        $existingBk = BahanKajian::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'D3 Keperawatan',
            'kode_bk' => 'BK424',
            'bahan_kajian' => 'Karya Tulis Ilmiah Lama',
            'deskripsi' => 'Deskripsi lama',
            'referensi' => '-',
            'knowledge_area' => '-',
        ]);

        Livewire::test(BahanKajianManager::class)
            ->set('selected_id', null)
            ->set('kode_bk', 'BK424')
            ->set('bahan_kajian', 'Daftar Pustaka')
            ->set('deskripsi', 'Deskripsi KTI baru')
            ->set('knowledge_area', '-')
            ->set('referensi', '-')
            ->call('save')
            ->assertHasNoErrors();

        $updatedBk = BahanKajian::where('kurikulum_id', $kurikulum->id)->where('kode_bk', 'BK424')->first();
        $this->assertNotNull($updatedBk);
        $this->assertEquals($existingBk->id, $updatedBk->id);
        $this->assertEquals('Daftar Pustaka', $updatedBk->bahan_kajian);
        $this->assertEquals('Deskripsi KTI baru', $updatedBk->deskripsi);
    }

    public function test_bahan_kajian_edit_and_delete_succeeds_even_if_prodi_string_differs(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'D3 Keperawatan',
            'kode_prodi' => 'DKP',
            'jenjang' => 'D3',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $user = User::factory()->create(['role' => 'Kaprodi']);
        $user->profil()->create([
            'prodi' => 'D-3 Keperawatan', // Slightly different string
            'fakultas' => 'Fakultas Kesehatan',
            'nidn' => '9988776611',
            'nik' => '9988776611',
            'nama_lengkap' => 'Kaprodi Keperawatan 2',
            'gender' => 'P',
        ]);
        $this->actingAs($user);

        $bk = BahanKajian::create([
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'D3 Keperawatan',
            'kode_bk' => 'BK425',
            'bahan_kajian' => 'Presentasi',
            'deskripsi' => 'Deskripsi Presentasi',
            'referensi' => '-',
            'knowledge_area' => '-',
        ]);

        // Edit test
        Livewire::test(BahanKajianManager::class)
            ->call('edit', $bk->id)
            ->assertHasNoErrors()
            ->assertSet('kode_bk', 'BK425')
            ->assertSet('bahan_kajian', 'Presentasi');

        // Delete test
        Livewire::test(BahanKajianManager::class)
            ->call('confirmDelete', $bk->id)
            ->call('delete')
            ->assertHasNoErrors();

        $this->assertDatabaseMissing('bahan_kajian', ['id' => $bk->id]);
    }
}
