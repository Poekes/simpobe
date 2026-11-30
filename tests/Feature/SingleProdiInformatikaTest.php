<?php

namespace Tests\Feature;

use App\Livewire\KurikulumManager;
use App\Livewire\ProdiManager;
use App\Livewire\VisiMisiManager;
use App\Models\Cpl;
use App\Models\DosenProfil;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\SubCpmk;
use App\Models\User;
use App\Models\VisiMisi;
use Database\Seeders\DosenInformatikaSeeder;
use Database\Seeders\DummyRpsSeeder;
use Database\Seeders\SimpobeSqlSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Schema;
use Livewire\Livewire;
use Tests\TestCase;

class SingleProdiInformatikaTest extends TestCase
{
    use RefreshDatabase;

    /**
     * Verify prodi_id and id_prodi columns have been removed from database schema.
     */
    public function test_prodi_id_columns_are_removed_from_schema(): void
    {
        $this->assertFalse(Schema::hasColumn('kurikulums', 'prodi_id'));
        $this->assertFalse(Schema::hasColumn('kurikulums', 'id_prodi'));
        $this->assertFalse(Schema::hasColumn('rps', 'prodi_id'));
        $this->assertFalse(Schema::hasColumn('rps', 'id_prodi'));
        $this->assertFalse(Schema::hasColumn('visi_misi', 'prodi_id'));
        $this->assertFalse(Schema::hasColumn('visi_misi', 'id_prodi'));
    }

    /**
     * Verify DosenInformatikaSeeder clears non-Informatika prodi, curriculums, and old users.
     */
    public function test_dosen_informatika_seeder_enforces_single_prodi_and_dummy_lecturers(): void
    {
        $fakultasLain = Fakultas::create([
            'nama_fakultas' => 'Fakultas Ekonomi',
            'kode_fakultas' => 'FE',
        ]);

        Prodi::create([
            'nama_prodi' => 'S1 Akuntansi',
            'kode_prodi' => 'AKT-S1',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultasLain->id,
        ]);

        $kurikulumLain = Kurikulum::create([
            'nama_kurikulum' => 'Kurikulum Akuntansi 2024',
            'tahun' => 2024,
            'is_aktif' => true,
        ]);

        $cplLain = new Cpl([
            'kode_cpl' => 'CPL-AKT-01',
            'deskripsi_cpl' => 'Mampu menyusun laporan keuangan',
            'prodi' => 'S1 Akuntansi',
        ]);
        $cplLain->kurikulum_id = $kurikulumLain->id;
        $cplLain->save();

        $oldUser = User::factory()->create([
            'name' => 'Dosen Lama',
            'email' => 'old.user@example.com',
        ]);

        DosenProfil::create([
            'user_id' => $oldUser->id,
            'nik' => '999999999',
            'prodi' => 'S1 Akuntansi',
            'fakultas' => 'Fakultas Ekonomi',
        ]);

        $rps = Rps::create([
            'kode_mk' => 'INF101',
            'koordinator_id' => $oldUser->id,
            'user_id' => $oldUser->id,
            'tahun_ajaran' => '2025/2026',
            'status' => 'draft',
        ]);

        $this->seed(DosenInformatikaSeeder::class);

        $this->assertSame(1, Fakultas::count());
        $this->assertSame('Sains dan Teknologi', Fakultas::currentName());
        $this->assertSame(1, Prodi::count());
        $this->assertSame('S1 Informatika', Prodi::currentName());
        $this->assertSame('INF-S1', Prodi::currentKode());

        $this->assertSame(1, Kurikulum::count());
        $this->assertSame('Kurikulum OBE - S1 Informatika', Kurikulum::first()->nama_kurikulum);
        $this->assertDatabaseMissing('kurikulums', ['nama_kurikulum' => 'Kurikulum Akuntansi 2024']);
        $this->assertDatabaseMissing('cpl_prodi', ['kode_cpl' => 'CPL-AKT-01']);

        $expectedEmails = [
            'budi.santoso@simpobe.ac.id',
            'siti.aminah@simpobe.ac.id',
            'andi.wijaya@simpobe.ac.id',
            'dewi.lestari@simpobe.ac.id',
            'rizky.pratama@simpobe.ac.id',
            'obe-informatika@simpobe.ac.id',
        ];

        $this->assertSame(6, User::count());
        $this->assertDatabaseMissing('users', ['email' => 'old.user@example.com']);
        $this->assertDatabaseMissing('dosen_profils', ['nik' => '999999999']);

        foreach ($expectedEmails as $email) {
            $dosen = User::where('email', $email)->first();
            $this->assertNotNull($dosen);
            $this->assertSame('S1 Informatika', $dosen->profil?->prodi);
            $this->assertSame('Sains dan Teknologi', $dosen->profil?->fakultas);
        }

        $kaprodi = User::where('email', 'budi.santoso@simpobe.ac.id')->first();
        $this->assertSame(1, (int) $kaprodi->level);

        $obeInformatika = User::where('email', 'obe-informatika@simpobe.ac.id')->first();
        $this->assertNotNull($obeInformatika);
        $this->assertSame(1, (int) $obeInformatika->level);
        $this->assertSame('Kaprodi', $obeInformatika->role);

        $rps->refresh();
        $this->assertSame($kaprodi->id, $rps->koordinator_id);
        $this->assertSame($kaprodi->id, $rps->user_id);
    }

    /**
     * Verify KurikulumManager and VisiMisiManager operate without prodi_id.
     */
    public function test_kurikulum_and_visi_misi_managers_operate_without_prodi_id(): void
    {
        $this->seed(DosenInformatikaSeeder::class);

        $kaprodi = User::where('email', 'budi.santoso@simpobe.ac.id')->firstOrFail();
        $fakultas = Fakultas::current();

        $this->actingAs($kaprodi);

        Livewire::test(KurikulumManager::class)
            ->set('nama_kurikulum', 'Kurikulum OBE S1 Informatika 2026')
            ->set('tahun', 2026)
            ->set('is_aktif', true)
            ->set('deskripsi', 'Kurikulum khusus S1 Informatika')
            ->call('save')
            ->assertHasNoErrors();

        $this->assertDatabaseHas('kurikulums', [
            'nama_kurikulum' => 'Kurikulum OBE S1 Informatika 2026',
            'tahun' => 2026,
        ]);

        Livewire::test(VisiMisiManager::class)
            ->set('tipe', 'Prodi')
            ->set('fakultas_id', $fakultas->id)
            ->set('visi', 'Menjadi program studi S1 Informatika unggul.')
            ->set('misi', 'Menyelenggarakan pendidikan informatika berkualitas.')
            ->call('saveVisiMisi')
            ->assertHasNoErrors();

        $this->assertDatabaseHas('visi_misi', [
            'tipe' => 'Prodi',
            'fakultas_id' => $fakultas->id,
            'visi' => 'Menjadi program studi S1 Informatika unggul.',
        ]);

        $this->assertNotNull(VisiMisi::where('tipe', 'Prodi')->first());
    }

    /**
     * Verify ProdiManager prevents adding a second prodi beyond S1 Informatika.
     */
    public function test_prodi_manager_prevents_creating_more_than_one_prodi(): void
    {
        $this->seed(DosenInformatikaSeeder::class);

        $kaprodi = User::where('email', 'budi.santoso@simpobe.ac.id')->firstOrFail();
        $fakultas = Fakultas::current();

        $this->actingAs($kaprodi);

        Livewire::test(ProdiManager::class)
            ->set('fakultas_id', $fakultas->id)
            ->set('nama_prodi', 'S1 Sistem Informasi')
            ->set('kode_prodi', 'SI-S1')
            ->set('jenjang', 'S1')
            ->call('saveProdi')
            ->assertHasNoErrors();

        $this->assertSame(1, Prodi::count());
        $this->assertDatabaseMissing('prodi', ['kode_prodi' => 'SI-S1']);
    }

    /**
     * Verify DummyRpsSeeder populates IK2201 and Sub-CPMK records with materi_pembelajaran.
     */
    public function test_dummy_rps_seeder_populates_sub_cpmk_with_materi_pembelajaran(): void
    {
        $this->seed(DummyRpsSeeder::class);
        $this->seed(DummyRpsSeeder::class);

        $this->assertDatabaseHas('mata_kuliah', [
            'kode_mk' => 'IK2201',
            'prodi' => 'S1 Informatika',
        ]);

        for ($i = 1; $i <= 4; $i++) {
            $subCpmk = SubCpmk::where('kode_sub_cpmk', 'SUB-CPMK-'.$i)->first();
            $this->assertNotNull($subCpmk);
            $this->assertNotEmpty($subCpmk->materi_pembelajaran);
        }
    }

    /**
     * Verify SimpobeSqlSeeder safely splits SQL statements and skips non-MySQL drivers.
     */
    public function test_simpobe_sql_seeder_parses_statements_and_skips_sqlite(): void
    {
        $sql = "-- comment\n/* block comment; */\nINSERT INTO `mata_kuliah` VALUES ('IK;101', 'It\\'s OK; still string', 'double''quote;');\n/*!40101 SET NAMES utf8mb4 */;\n";

        $statements = SimpobeSqlSeeder::extractSqlStatements($sql);

        $this->assertCount(2, $statements);
        $this->assertStringStartsWith('INSERT INTO `mata_kuliah`', $statements[0]);
        $this->assertSame('/*!40101 SET NAMES utf8mb4 */', $statements[1]);

        $this->seed(SimpobeSqlSeeder::class);
        $this->assertSame(0, User::count());
    }
}
