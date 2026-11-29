<?php

namespace Tests\Feature;

use App\Livewire\RpsManager;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class RpsEditTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_edit_existing_rps(): void
    {
        // 1. Setup User / Koordinator
        $user = User::factory()->create();

        // Setup Fakultas
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        // 2. Setup Prodi
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // Setup Kurikulum
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        // 3. Setup Mata Kuliah
        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 4. Setup RPS
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Original Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($user);

        // 5. Test Livewire component loading and data hydration
        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        $component->assertSet('rpsId', $rps->id);
        $component->assertSet('deskripsi', 'Original Description');
        $component->assertSet('tahun_ajaran', '2025/2026');
        $component->assertSee('Preview PDF');
        $component->assertSeeHtml(route('rps.pdf', $rps->id));

        // 6. Edit description and save
        $component->set('deskripsi', 'Updated Description')
            ->call('save')
            ->assertHasNoErrors()
            ->assertRedirect(route('rps.index'));

        // 7. Verify database was updated and NOT duplicated
        $this->assertCount(1, Rps::all());
        $this->assertEquals('Updated Description', $rps->fresh()->deskripsi);
    }

    public function test_unauthorized_user_cannot_edit_rps(): void
    {
        // Setup owner user
        $owner = User::factory()->create();

        // Setup unauthorized user
        $unauthorizedUser = User::factory()->create([
            'role' => 'Dosen',
        ]);

        // Setup Fakultas, Prodi, Kurikulum, MK, RPS owned by owner
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $owner->id,
            'deskripsi' => 'Original Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $owner->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($unauthorizedUser);

        // Expect 403 Forbidden when initializing component with this ID
        Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->assertStatus(403);
    }

    public function test_rps_page_enhancements_features(): void
    {
        $user = User::factory()->create();
        $user2 = User::factory()->create();

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Original Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // Create detail
        $detail = \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 08:00-09:40',
            'sub_cpmk' => '["Sub-1"]',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([
                ['label' => 'Tugas', 'bobot' => 10, 'custom' => ''],
                ['label' => 'CustomLainnya', 'bobot' => 5, 'custom' => 'CustomLainnya'],
            ]),
            'metode_pembelajaran' => json_encode(['daring' => false, 'luring' => true, 'teknik' => '', 'metode' => '']),
            'pustaka' => json_encode(['materi' => '', 'referensi_indices' => []]),
            'bobot' => 15,
            'pengampu_ids' => json_encode([$user->id]),
            'pengampu_id' => $user->id,
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        // 1. Check loaded multiple Sub-CPMK and Pengampu and dynamic assessment labels
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(1, $weeklyPlans);
        $this->assertEquals(['Sub-1'], $weeklyPlans[0]['sub_cpmk']);
        $this->assertEquals([$user->id], $weeklyPlans[0]['pengampu_ids']);
        $this->assertTrue(isset($weeklyPlans[0]['metode_penilaian']['Lainnya_0']));
        $this->assertEquals('CustomLainnya', $weeklyPlans[0]['metode_penilaian']['Lainnya_0']['custom']);

        // 2. Add and remove Sub-CPMK to Row
        $component->call('addSubCpmkToRow', 0);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(2, $weeklyPlans[0]['sub_cpmk']);
        $component->call('removeSubCpmkFromRow', 0, 1);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(1, $weeklyPlans[0]['sub_cpmk']);

        // 3. Add and remove Pengampu to Row
        $component->call('addPengampuToRow', 0, $user2->id);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertEquals([$user->id, $user2->id], $weeklyPlans[0]['pengampu_ids']);
        $component->call('removePengampuFromRow', 0, $user2->id);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertEquals([$user->id], $weeklyPlans[0]['pengampu_ids']);

        // 4. Add and remove dynamic Lainnya
        $component->call('addLainnyas', 0);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertTrue(isset($weeklyPlans[0]['metode_penilaian']['Lainnya_1']));

        $component->call('removeLainnya', 0, 'Lainnya_1');
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertFalse(isset($weeklyPlans[0]['metode_penilaian']['Lainnya_1']));

        // 5. Insert Plan Row After
        $component->call('insertPlanRowAfter', 0);
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(2, $weeklyPlans);
        $this->assertEquals(2, $weeklyPlans[1]['pertemuan']);

        // 6. Save and verify serialization
        $component->call('save')
            ->assertHasNoErrors()
            ->assertRedirect(route('rps.index'));

        $this->assertCount(2, \App\Models\RpsDetail::where('rps_id', $rps->id)->get());
        $savedDetail = \App\Models\RpsDetail::where('rps_id', $rps->id)->orderBy('id', 'asc')->first();

        // Assert sub_cpmk is JSON array
        $this->assertEquals('["Sub-1"]', $savedDetail->sub_cpmk);
        // Assert pengampu_ids is JSON array and pengampu_id is first element
        $this->assertEquals(json_encode([$user->id]), $savedDetail->pengampu_ids);
        $this->assertEquals($user->id, $savedDetail->pengampu_id);
    }

    public function test_tugas_data_not_overwritten_by_other_types_on_load(): void
    {
        $user = User::factory()->create();

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Original Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // Create detail with both Tugas and Quiz checked
        $detail = \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 08:00-09:40',
            'sub_cpmk' => '["Sub-1"]',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([
                ['label' => 'Tugas', 'bobot' => 10, 'custom' => ''],
                ['label' => 'Quiz', 'bobot' => 5, 'custom' => ''],
            ]),
            'metode_pembelajaran' => json_encode(['daring' => false, 'luring' => true, 'teknik' => '', 'metode' => '']),
            'pustaka' => json_encode(['materi' => '', 'referensi_indices' => []]),
            'bobot' => 15,
            'pengampu_ids' => json_encode([$user->id]),
            'pengampu_id' => $user->id,
        ]);

        // Create Tugas task
        \App\Models\RpsTugas::create([
            'rps_id' => $rps->id,
            'pertemuan' => [1],
            'tipe' => 'Tugas',
            'tujuan' => 'Tugas Tujuan',
            'uraian' => 'Tugas Uraian',
        ]);

        // Create Quiz task
        \App\Models\RpsTugas::create([
            'rps_id' => $rps->id,
            'pertemuan' => [1],
            'tipe' => 'Quiz',
            'uraian' => 'Quiz Uraian',
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        $tasks = $component->get('tasks');
        $this->assertEquals('Tugas Tujuan', $tasks[1]['tujuan']);
        $this->assertEquals('Tugas Uraian', $tasks[1]['uraian']);

        $quizPlans = $component->get('quizPlans');
        $this->assertEquals('Quiz Uraian', $quizPlans[1]);
    }

    public function test_scalsa_mbz_downloads(): void
    {
        $user = User::factory()->create();
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'RPS Description',
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($user);

        // Test download scalsa lama
        $templateLama = base_path('Course Moodle Lama.mbz');
        $hasAnyMbz = file_exists($templateLama)
            || file_exists(base_path('Course Moodle.mbz'))
            || ! empty(glob(base_path('*.mbz')))
            || ! empty(glob(storage_path('app/*.mbz')));

        $responseLama = $this->get(route('rps.mbz', ['id' => $rps->id, 'version' => 'lama']));
        if ($hasAnyMbz) {
            $responseLama->assertStatus(200);
            $responseLama->assertHeader('content-disposition', 'attachment; filename=Backup_Moodle_MK101.mbz');
        } else {
            $responseLama->assertStatus(302);
        }

        // Test download scalsa baru
        $templateBaru = base_path('Course Moodle Baru.mbz');
        $hasBaruMbz = file_exists($templateBaru)
            || $hasAnyMbz; // fallback will use any available .mbz

        $responseBaru = $this->get(route('rps.mbz', ['id' => $rps->id, 'version' => 'baru']));
        if ($hasBaruMbz) {
            $responseBaru->assertStatus(200);
            $responseBaru->assertHeader('content-disposition', 'attachment; filename=Backup_Moodle_MK101.mbz');
        } else {
            $responseBaru->assertStatus(302);
        }
    }

    public function test_user_can_add_manual_pengampu_dosen(): void
    {
        $user = User::factory()->create(['role' => 'Kaprodi']);
        $this->actingAs($user);

        Livewire::test(RpsManager::class)
            ->set('searchDosenPengampu', 'Dr. Dosen Tamu Manual, M.Kom')
            ->call('addManualPengampu')
            ->assertSet('pengampu_ids', ['Dr. Dosen Tamu Manual, M.Kom'])
            ->assertSet('searchDosenPengampu', '')
            ->call('removePengampu', 'Dr. Dosen Tamu Manual, M.Kom')
            ->assertSet('pengampu_ids', []);
    }

    public function test_fill_dummy_data_distributes_100_percent_total_weight(): void
    {
        $user = User::factory()->create(['role' => 'Kaprodi']);
        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class)
            ->set('startDate', '2026-09-01')
            ->set('isiDummy', true)
            ->call('fillDummyData');

        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(16, $weeklyPlans);

        $calculatedSumsAndLimits = $component->instance()->getMetodePenilaianSumsAndLimits();
        $totalSum = 0;
        foreach ($calculatedSumsAndLimits as $data) {
            $totalSum += $data['sum'];
        }

        $this->assertEquals(100.0, round($totalSum, 2));

        $utsData = $component->get('utsData');
        $uasData = $component->get('uasData');
        $this->assertNotEmpty($utsData['soal']);
        $this->assertNotEmpty($uasData['soal']);
        $this->assertEquals(25.0, (float) array_values($utsData['soal'])[0]['bobot']);
        $this->assertEquals(25.0, (float) array_values($uasData['soal'])[0]['bobot']);
    }

    public function test_admin_and_authorized_roles_can_edit_and_delete_rps(): void
    {
        $koordinator = User::factory()->create(['role' => 'dosen', 'level' => 0]);
        $admin = User::factory()->create(['role' => 'admin', 'level' => 1]);
        $kaprodi = User::factory()->create(['role' => 'Kaprodi', 'level' => 0]);
        $sekprodi = User::factory()->create(['role' => 'Sekprodi', 'level' => 0]);
        $dekan = User::factory()->create(['role' => 'Dekan', 'level' => 0]);
        $otherDosen = User::factory()->create(['role' => 'dosen', 'level' => 0]);

        $rps = Rps::create([
            'kode_mk' => 'MK999',
            'user_id' => $koordinator->id,
            'koordinator_id' => $koordinator->id,
            'tahun_ajaran' => '2026/2027',
            'deskripsi' => 'RPS Permission Test',
        ]);

        $this->assertTrue($admin->canEditOrDeleteRps($rps));
        $this->assertTrue($kaprodi->canEditOrDeleteRps($rps));
        $this->assertTrue($sekprodi->canEditOrDeleteRps($rps));
        $this->assertTrue($dekan->canEditOrDeleteRps($rps));
        $this->assertTrue($koordinator->canEditOrDeleteRps($rps));
        $this->assertFalse($otherDosen->canEditOrDeleteRps($rps));
    }

    public function test_save_and_preview_saves_changes_and_dispatches_pdf_event(): void
    {
        $user = User::factory()->create(['role' => 'Kaprodi']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi Lama',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($user);

        Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->set('deskripsi', 'Deskripsi Baru Untuk PDF')
            ->call('saveAndPreview')
            ->assertHasNoErrors()
            ->assertDispatched('open-pdf-preview', url: route('rps.pdf', $rps->id));

        $this->assertEquals('Deskripsi Baru Untuk PDF', $rps->fresh()->deskripsi);
    }

    public function test_partisipasi_keaktifan_plans_loaded_and_saved_properly(): void
    {
        $user = User::factory()->create(['role' => 'Kaprodi']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'RPS Deskripsi',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 9,
            'pertemuan' => 9,
            'waktu' => 'Senin 08:00',
            'sub_cpmk' => '["Sub-9"]',
            'metode_penilaian' => json_encode([['label' => 'Keaktifan', 'bobot' => 10, 'custom' => '']]),
            'metode_pembelajaran' => json_encode(['daring' => false, 'luring' => true]),
            'bobot' => 10,
            'pengampu_id' => $user->id,
        ]);

        \App\Models\RpsTugas::create([
            'rps_id' => $rps->id,
            'pertemuan' => [9],
            'tipe' => 'Keaktifan',
            'uraian' => 'Diskusi Kasus Pertemuan 9',
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        $partisipasiPlans = $component->get('partisipasiPlans');
        $this->assertEquals('Diskusi Kasus Pertemuan 9', $partisipasiPlans[9] ?? null);

        // Edit and save
        $component->set('partisipasiPlans.9', 'Diskusi Kasus Pertemuan 9 Updated')
            ->call('save')
            ->assertHasNoErrors();

        $savedTask = \App\Models\RpsTugas::where('rps_id', $rps->id)->where('tipe', 'Keaktifan')->first();
        $this->assertNotNull($savedTask);
        $this->assertEquals('Diskusi Kasus Pertemuan 9 Updated', $savedTask->uraian);
    }

    public function test_mount_prefills_schedule_settings_from_existing_rps_details(): void
    {
        $user = User::factory()->create();

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK303',
            'nama_mk' => 'Jaringan Komputer',
            'sks' => 3,
            'smt' => 4,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS Jarkom',
            'bahan_kajian' => ['Bahan Jarkom'],
            'pustaka' => ['Buku Jarkom'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => "Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101\nKelas B: Selasa, 02-Sep-2026 (10:00-11:40) - Ruang 202",
            'sub_cpmk' => '["Sub-1"]',
            'pengampu_id' => $user->id,
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        $this->assertEquals('2026-09-01', $component->get('startDate'));
        $this->assertEquals(2, $component->get('classCount'));

        $schedules = $component->get('classSchedules');
        $this->assertCount(2, $schedules);
        $this->assertEquals('A', $schedules[0]['name']);
        $this->assertEquals('08:00', $schedules[0]['start_time']);
        $this->assertEquals('09:40', $schedules[0]['end_time']);
        $this->assertEquals('Lab 101', $schedules[0]['ruang']);

        $this->assertEquals('B', $schedules[1]['name']);
        $this->assertEquals('10:00', $schedules[1]['start_time']);
        $this->assertEquals('11:40', $schedules[1]['end_time']);
        $this->assertEquals('Ruang 202', $schedules[1]['ruang']);
    }

    public function test_editing_schedule_settings_updates_and_saves_rps_details(): void
    {
        $user = User::factory()->create();

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK404',
            'nama_mk' => 'Sistem Operasi',
            'sks' => 3,
            'smt' => 3,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS Sisop',
            'bahan_kajian' => ['Bahan Sisop'],
            'pustaka' => ['Buku Sisop'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101',
            'sub_cpmk' => '["Sub-1"]',
            'pengampu_id' => $user->id,
        ]);

        $this->actingAs($user);

        // Edit schedule settings: date to 2026-09-14, 2 classes, Class A (+1 day offset, room c301), Class B (+2 day offset, room c302)
        $component = Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->set('startDate', '2026-09-14')
            ->set('classCount', 2)
            ->set('classSchedules.0.day_offset', 1)
            ->set('classSchedules.0.ruang', 'c301')
            ->set('classSchedules.1.day_offset', 2)
            ->set('classSchedules.1.ruang', 'c302')
            ->call('save')
            ->assertHasNoErrors();

        // Verify updated database records
        $detail = \App\Models\RpsDetail::where('rps_id', $rps->id)->where('minggu', 1)->first();
        $this->assertNotNull($detail);
        $this->assertStringContainsString('Kelas A: Selasa, 15-Sep-2026 (08:00-09:40) - Ruang: c301', $detail->waktu);
        $this->assertStringContainsString('Kelas B: Rabu, 16-Sep-2026 (08:00-09:40) - Ruang: c302', $detail->waktu);

        // Re-mount component and verify loaded state
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals('2026-09-14', $reloaded->get('startDate'));
        $this->assertEquals(2, $reloaded->get('classCount'));
        $schedules = $reloaded->get('classSchedules');
        $this->assertEquals('c301', $schedules[0]['ruang']);
        $this->assertEquals(1, $schedules[0]['day_offset']);
        $this->assertEquals('c302', $schedules[1]['ruang']);
        $this->assertEquals(2, $schedules[1]['day_offset']);
    }

    public function test_manual_edits_to_weekly_plans_waktu_are_preserved_on_save(): void
    {
        $user = User::factory()->create(['role' => 'Dosen']);
        $fakultas = \App\Models\Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST']);
        $prodi = Prodi::create(['nama_prodi' => 'Informatika', 'kode_prodi' => 'INF', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK999', 'nama_mk' => 'Mata Kuliah Manual', 'sks' => 3, 'smt' => 1, 'sks_teori' => 3, 'sks_praktik' => 0, 'kurikulum_id' => $kurikulum->id]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'RPS Test Manual Waktu',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Pustaka 1'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101',
            'sub_cpmk' => '["Sub-1"]',
            'pengampu_id' => $user->id,
        ]);

        $this->actingAs($user);

        $customWaktu = "Kelas A: Rabu, 09-Sep-2026 (12:50-14:30) - Ruang: D409\nKelas B: Rabu, 09-Sep-2026 (07:50-09:30) - Ruang: E204";

        Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->set('weeklyPlans.0.waktu', $customWaktu)
            ->call('save')
            ->assertHasNoErrors();

        $detail = \App\Models\RpsDetail::where('rps_id', $rps->id)->where('minggu', 1)->first();
        $this->assertNotNull($detail);
        $this->assertEquals($customWaktu, $detail->waktu);
    }

    public function test_dosen_from_different_prodi_cannot_edit_rps(): void
    {
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Teknik',
            'kode_fakultas' => 'FT',
        ]);

        $prodiA = Prodi::create([
            'nama_prodi' => 'Teknik Informatika',
            'kode_prodi' => 'TI',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $prodiB = Prodi::create([
            'nama_prodi' => 'Teknik Elektro',
            'kode_prodi' => 'TE',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $userProdiA = User::factory()->create();
        \App\Models\DosenProfil::create([
            'user_id' => $userProdiA->id,
            'nik' => '11111',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
        ]);

        $userProdiB = User::factory()->create();
        \App\Models\DosenProfil::create([
            'user_id' => $userProdiB->id,
            'nik' => '22222',
            'prodi' => 'Teknik Elektro',
            'fakultas' => 'Fakultas Teknik',
        ]);

        $rpsProdiA = Rps::create([
            'kode_mk' => 'TI101',
            'koordinator_id' => $userProdiA->id,
            'deskripsi' => 'RPS TI',
            'prodi_id' => $prodiA->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // User from Prodi A can edit RPS in Prodi A
        $this->assertTrue($userProdiA->canEditOrDeleteRps($rpsProdiA));

        // User from Prodi B cannot edit RPS in Prodi A
        $this->assertFalse($userProdiB->canEditOrDeleteRps($rpsProdiA));
    }

    public function test_verifikator_is_dekan_when_coordinator_is_kaprodi(): void
    {
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Teknik',
            'kode_fakultas' => 'FT',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Teknik Informatika',
            'kode_prodi' => 'TI',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // Kaprodi who is also the coordinator of RPS
        $kaprodiUser = User::factory()->create(['role' => 'Kaprodi']);
        \App\Models\DosenProfil::create([
            'user_id' => $kaprodiUser->id,
            'nik' => '33333',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
            'jabatan_struktural' => 'Kaprodi',
        ]);

        // Dekan
        $dekanUser = User::factory()->create(['role' => 'Dekan']);
        \App\Models\DosenProfil::create([
            'user_id' => $dekanUser->id,
            'nik' => '44444',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
            'jabatan_struktural' => 'Dekan',
        ]);

        $rps = Rps::create([
            'kode_mk' => 'TI102',
            'koordinator_id' => $kaprodiUser->id,
            'deskripsi' => 'RPS Kaprodi',
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $verifierInfo = $rps->getVerifikatorInfo();
        $this->assertEquals('dekan', $verifierInfo['role']);
        $this->assertEquals('Dekan', $verifierInfo['title']);
        $this->assertEquals($dekanUser->id, $verifierInfo['user']->id);
    }

    public function test_waktu_column_supports_long_multi_class_schedule_string(): void
    {
        $user = User::factory()->create(['role' => 'Kaprodi']);
        $rps = Rps::create([
            'kode_mk' => 'MK_MULTI_CLASS',
            'koordinator_id' => $user->id,
            'deskripsi' => 'RPS Multi Class',
            'tahun_ajaran' => '2025/2026',
        ]);

        $longWaktu = 'Kelas A: Rabu, 19-Aug-2026 (08:00-09:40) Kelas B: Kamis, 20-Aug-2026 (08:00-09:40) Kelas C: Jumat, 21-Aug-2026 (08:00-09:40) Kelas D: Sabtu, 22-Aug-2026 (08:00-09:40) Kelas E: Minggu, 23-Aug-2026 (08:00-09:40) Kelas F: Senin, 24-Aug-2026 (08:00-09:40) Kelas G: Selasa, 25-Aug-2026 (08:00-09:40) Kelas H: Rabu, 26-Aug-2026 (08:00-09:40) Kelas I: Kamis, 27-Aug-2026 (08:00-09:40) Kelas J: Jumat, 28-Aug-2026 (08:00-09:40)';

        $detail = \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => $longWaktu,
            'pengampu_id' => $user->id,
        ]);

        $this->assertEquals($longWaktu, $detail->fresh()->waktu);
    }

    public function test_rps_can_be_saved_even_when_total_bobot_is_under_100_percent(): void
    {
        $user = User::factory()->create();
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Kebidanan',
            'kode_prodi' => 'KEB',
            'jenjang' => 'D3',
            'fakultas_id' => $fakultas->id,
        ]);
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Kebidanan',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'KEB101',
            'nama_mk' => 'Konsep Kebidanan',
            'sks' => 2,
            'smt' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS Kebidanan',
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($user);

        // Test saving with total bobot 50% (under 100%)
        Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->set('weeklyPlans.0.bobot', 50)
            ->call('save')
            ->assertHasNoErrors()
            ->assertRedirect(route('rps.index'));

        $this->assertDatabaseHas('rps', [
            'id' => $rps->id,
            'kode_mk' => 'KEB101',
        ]);
    }

    public function test_rps_can_be_saved_even_when_total_bobot_exceeds_100_percent(): void
    {
        $user = User::factory()->create();
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Kebidanan',
            'kode_prodi' => 'KEB',
            'jenjang' => 'D3',
            'fakultas_id' => $fakultas->id,
        ]);
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Kebidanan',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'KEB102',
            'nama_mk' => 'Asuhan Kebidanan II',
            'sks' => 3,
            'smt' => 2,
            'kurikulum_id' => $kurikulum->id,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS Kebidanan 2',
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $this->actingAs($user);

        // Test saving with total bobot 120% (over 100%)
        Livewire::test(RpsManager::class, ['id' => $rps->id])
            ->set('weeklyPlans.0.bobot', 120)
            ->call('save')
            ->assertHasNoErrors()
            ->assertRedirect(route('rps.index'));

        $this->assertDatabaseHas('rps', [
            'id' => $rps->id,
            'kode_mk' => 'KEB102',
        ]);
    }

    public function test_editing_start_date_updates_schedules_and_persists_on_reload(): void
    {
        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'S1 Kebidanan',
            'kode_prodi' => 'KBD',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $user = User::factory()->create(['role' => 'kaprodi']);
        $user->profil()->create(['prodi' => 'S1 Kebidanan', 'fakultas' => 'Fakultas Kesehatan', 'nik' => '999111']);
        $user->refresh();

        $kurikulum = \App\Models\Kurikulum::create([
            'nama_kurikulum' => 'Kurikulum 2026',
            'tahun' => 2026,
            'is_aktif' => true,
            'prodi_id' => $prodi->id,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'KBD201',
            'nama_mk' => 'Asuhan Kebidanan',
            'sks' => 3,
            'smt' => 2,
            'kurikulum_id' => $kurikulum->id,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'RPS Asuhan Kebidanan',
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 01-Sep-2025 (08:00-09:40)',
            'sub_cpmk' => json_encode(['SUB1']),
            'pengampu_id' => $user->id,
        ]);

        $this->actingAs($user);

        // Mount and verify initial startDate loaded from existing detail
        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals('2025-09-01', $component->get('startDate'));

        // Change start date to 2026-03-02
        $component->set('startDate', '2026-03-02')
            ->call('save')
            ->assertHasNoErrors();

        // Verify database detail has updated date
        $detail = \App\Models\RpsDetail::where('rps_id', $rps->id)->where('minggu', 1)->first();
        $this->assertNotNull($detail);
        $this->assertStringContainsString('02-Mar-2026', $detail->waktu);

        // Re-mount component and verify loaded startDate is updated
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals('2026-03-02', $reloaded->get('startDate'));
    }

    public function test_valid_dosen_scope_excludes_dosen_with_dosen_format_nik(): void
    {
        $realDosen = User::factory()->create(['name' => 'Dosen Asli S.T., M.T.']);
        $realDosen->profil()->create([
            'nik' => '198501012010121001',
            'nidn' => '0601018501',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
        ]);

        $dummyDosen = User::factory()->create(['name' => 'Dosen Dummy Auto']);
        $dummyDosen->profil()->create([
            'nik' => 'DOSEN_187_283',
            'nidn' => 'DOSEN_187_283',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
        ]);

        $validDosens = User::validDosen()->get();

        $this->assertTrue($validDosens->contains($realDosen));
        $this->assertFalse($validDosens->contains($dummyDosen));
    }

    public function test_schedule_settings_are_persisted_and_reloaded_on_edit(): void
    {
        $user = User::factory()->create();
        $user->profil()->create([
            'nik' => '198501012010121002',
            'nidn' => '0601018502',
            'prodi' => 'Teknik Informatika',
            'fakultas' => 'Fakultas Teknik',
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'TEST999',
            'nama_mk' => 'Pengujian Sistem',
            'sks' => 3,
            'smt' => 5,
        ]);

        $this->actingAs($user);

        $customSchedules = [
            0 => ['name' => 'A', 'day_offset' => 0, 'start_time' => '08:00', 'end_time' => '09:40', 'ruang' => 'Lab Komputer 1'],
            1 => ['name' => 'B', 'day_offset' => 2, 'start_time' => '10:00', 'end_time' => '11:40', 'ruang' => 'Ruang Teori 202'],
        ];

        $component = Livewire::test(RpsManager::class)
            ->set('kode_mk', $mk->kode_mk)
            ->set('koordinator_id', $user->id)
            ->set('tahun_ajaran', '2025/2026')
            ->set('startDate', '2026-09-01')
            ->set('classCount', 2)
            ->set('classSchedules', $customSchedules)
            ->call('save')
            ->assertHasNoErrors();

        $rps = Rps::where('kode_mk', 'TEST999')->first();
        $this->assertNotNull($rps);
        $this->assertNotNull($rps->jadwal_settings);
        $this->assertEquals('2026-09-01', $rps->jadwal_settings['start_date']);
        $this->assertEquals(2, $rps->jadwal_settings['class_count']);
        $this->assertEquals('Lab Komputer 1', $rps->jadwal_settings['class_schedules'][0]['ruang']);

        // Re-mount edit view and verify schedule settings are fully restored
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals('2026-09-01', $reloaded->get('startDate'));
        $this->assertEquals(2, $reloaded->get('classCount'));
        $reloadedSchedules = $reloaded->get('classSchedules');
        $this->assertEquals('Lab Komputer 1', $reloadedSchedules[0]['ruang']);
        $this->assertEquals('Ruang Teori 202', $reloadedSchedules[1]['ruang']);
    }

    public function test_removing_dosen_pengampu_from_header_removes_from_weekly_plans_and_persists_on_reload(): void
    {
        $user1 = User::factory()->create(['name' => 'Dosen Utama']);
        $user2 = User::factory()->create(['name' => 'Dosen Kedua']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan 2',
            'kode_fakultas' => 'FKES2',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Keperawatan 2',
            'kode_prodi' => 'KPR2',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'MKPENGAMPU1',
            'nama_mk' => 'Mata Kuliah Pengampu Test',
            'sks' => 2,
            'smt' => 1,
            'prodi_id' => $prodi->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
            'user_id' => $user1->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);
        $rps->pengampu()->attach([$user1->id, $user2->id]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 08:00-09:40',
            'sub_cpmk' => '["Sub-1"]',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([]),
            'metode_pembelajaran' => json_encode([]),
            'pustaka' => json_encode(['materi' => '', 'referensi_indices' => []]),
            'bobot' => 10,
            'pengampu_ids' => json_encode([$user1->id, $user2->id]),
            'pengampu_id' => $user1->id,
        ]);

        $this->actingAs($user1);

        // Mount and verify initial pengampu_ids
        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals([$user1->id, $user2->id], $component->get('pengampu_ids'));

        // Remove user2 from pengampu
        $component->call('removePengampu', $user2->id);

        $this->assertEquals([$user1->id], $component->get('pengampu_ids'));
        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertEquals([$user1->id], $weeklyPlans[0]['pengampu_ids']);

        // Save RPS
        $component->call('save')->assertHasNoErrors();

        // Verify database sync
        $rps->refresh();
        $this->assertEquals([$user1->id], $rps->pengampu->pluck('id')->toArray());
        $savedDetail = \App\Models\RpsDetail::where('rps_id', $rps->id)->first();
        $this->assertEquals(json_encode([$user1->id]), $savedDetail->pengampu_ids);

        // Re-mount component and verify user2 is NOT re-added
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertEquals([$user1->id], $reloaded->get('pengampu_ids'));
        $reloadedPlans = $reloaded->get('weeklyPlans');
        $this->assertEquals([$user1->id], $reloadedPlans[0]['pengampu_ids']);
    }

    public function test_removing_manual_dosen_pengampu_string_persists_deletion_on_reload(): void
    {
        $user1 = User::factory()->create(['name' => 'Dosen Reguler']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains 2',
            'kode_fakultas' => 'FSA2',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika 2',
            'kode_prodi' => 'INF2',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'MKMANUAL1',
            'nama_mk' => 'Mata Kuliah Manual Test',
            'sks' => 2,
            'smt' => 1,
            'prodi_id' => $prodi->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
            'user_id' => $user1->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);
        $rps->pengampu()->attach([$user1->id]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Kelas A: Senin, 08:00-09:40',
            'sub_cpmk' => '["Sub-1"]',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([]),
            'metode_pembelajaran' => json_encode([]),
            'pustaka' => json_encode(['materi' => '', 'referensi_indices' => []]),
            'bobot' => 10,
            'pengampu_ids' => json_encode([$user1->id, 'tim Manual']),
            'pengampu_id' => $user1->id,
        ]);

        $this->actingAs($user1);

        // Mount and verify manual string is loaded
        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertContains('tim Manual', $component->get('pengampu_ids'));

        // Remove manual string
        $component->call('removePengampu', 'tim Manual');
        $this->assertNotContains('tim Manual', $component->get('pengampu_ids'));

        // Save RPS
        $component->call('save')->assertHasNoErrors();

        // Re-mount component and verify manual string does NOT come back
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $this->assertNotContains('tim Manual', $reloaded->get('pengampu_ids'));
    }

    public function test_adding_pengampu_to_row_persists_on_save_and_reload_and_syncs_header(): void
    {
        $user1 = User::factory()->create(['name' => 'Dosen Utama']);
        $user2 = User::factory()->create(['name' => 'Dosen Pendamping']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains 3',
            'kode_fakultas' => 'FSA3',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika 3',
            'kode_prodi' => 'INF3',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'MKROWPENGAMPU',
            'nama_mk' => 'Mata Kuliah Row Pengampu Test',
            'sks' => 2,
            'smt' => 1,
            'prodi_id' => $prodi->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
            'user_id' => $user1->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);
        $rps->pengampu()->attach([$user1->id]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Senin, 08:00',
            'sub_cpmk' => '["Sub-1"]',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([]),
            'metode_pembelajaran' => json_encode([]),
            'pustaka' => json_encode(['materi' => '', 'referensi_indices' => []]),
            'bobot' => 10,
            'pengampu_ids' => json_encode([$user1->id]),
            'pengampu_id' => $user1->id,
        ]);

        $this->actingAs($user1);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        // Add user2 specifically to row index 0 (meeting 1)
        $component->call('addPengampuToRow', 0, $user2->id);

        // Verify header pengampu_ids now includes user2
        $this->assertContains($user2->id, $component->get('pengampu_ids'));

        // Save
        $component->call('save')->assertHasNoErrors();

        // Verify database state after save
        $savedDetail = \App\Models\RpsDetail::where('rps_id', $rps->id)->first();
        $savedPengampuIds = json_decode($savedDetail->pengampu_ids, true);
        $this->assertContains($user2->id, $savedPengampuIds);

        // Reload component and verify weekly row still has user2
        $reloaded = Livewire::test(RpsManager::class, ['id' => $rps->id]);
        $weeklyPlans = $reloaded->get('weeklyPlans');
        $this->assertContains($user2->id, $weeklyPlans[0]['pengampu_ids']);
    }

    public function test_user_can_reorder_weekly_plans_via_drag_and_drop(): void
    {
        $user1 = User::factory()->create(['name' => 'Dosen Satu']);
        $user2 = User::factory()->create(['name' => 'Dosen Dua']);

        $fakultas = \App\Models\Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST_REORDER',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF_REORDER',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MKREORDER',
            'nama_mk' => 'Mata Kuliah Reorder Test',
            'sks' => 2,
            'smt' => 1,
            'prodi_id' => $prodi->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
            'user_id' => $user1->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => 'Senin, 08:00',
            'sub_cpmk' => json_encode(['Sub-1']),
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode([]),
            'metode_pembelajaran' => json_encode([]),
            'pustaka' => json_encode(['materi' => 'Materi 1', 'referensi_indices' => []]),
            'bobot' => 10,
            'pengampu_ids' => json_encode([$user1->id]),
            'pengampu_id' => $user1->id,
        ]);

        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 2,
            'pertemuan' => 2,
            'waktu' => 'Senin, 10:00',
            'sub_cpmk' => json_encode(['Sub-2']),
            'indikator' => 'Indikator 2',
            'metode_penilaian' => json_encode([]),
            'metode_pembelajaran' => json_encode([]),
            'pustaka' => json_encode(['materi' => 'Materi 2', 'referensi_indices' => []]),
            'bobot' => 15,
            'pengampu_ids' => json_encode([$user2->id]),
            'pengampu_id' => $user2->id,
        ]);

        $this->actingAs($user1);

        $component = Livewire::test(RpsManager::class, ['id' => $rps->id]);

        // Drag row 0 (Sub-1) to row 1 (Sub-2)
        $component->call('reorderWeeklyPlans', 0, 1);

        $weeklyPlans = $component->get('weeklyPlans');

        // Check row 0 schedule remains Minggu 1, Pertemuan 1, but content moved from row 1 (Sub-2)
        $this->assertEquals(1, $weeklyPlans[0]['minggu']);
        $this->assertEquals(1, $weeklyPlans[0]['pertemuan']);
        $this->assertEquals(['Sub-2'], $weeklyPlans[0]['sub_cpmk']);
        $this->assertEquals([$user2->id], $weeklyPlans[0]['pengampu_ids']);

        // Check row 1 schedule remains Minggu 2, Pertemuan 2, but content moved from row 0 (Sub-1)
        $this->assertEquals(2, $weeklyPlans[1]['minggu']);
        $this->assertEquals(2, $weeklyPlans[1]['pertemuan']);
        $this->assertEquals(['Sub-1'], $weeklyPlans[1]['sub_cpmk']);
        $this->assertEquals([$user1->id], $weeklyPlans[1]['pengampu_ids']);
    }
}
