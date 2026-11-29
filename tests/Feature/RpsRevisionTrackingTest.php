<?php

namespace Tests\Feature;

use App\Models\Fakultas;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\RpsReviewLog;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class RpsRevisionTrackingTest extends TestCase
{
    use RefreshDatabase;

    public function test_kaprodi_can_reject_rps_with_revision_note(): void
    {
        $kaprodi = User::factory()->create(['role' => 'Kaprodi', 'level' => 2]);
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Ilmu Kesehatan', 'kode_fakultas' => 'FIKES']);
        $prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kaprodi->profil()->create([
            'nik' => '12345678',
            'prodi' => 'S1 Keperawatan',
            'fakultas' => 'Fakultas Ilmu Kesehatan',
            'jabatan_struktural' => 'Kaprodi',
        ]);

        $dosen = User::factory()->create(['role' => 'dosen', 'level' => 0]);
        $mk = MataKuliah::create(['kode_mk' => 'MK-REV1', 'nama_mk' => 'Asuhan Keperawatan Dasar', 'sks' => 3, 'smt' => 1]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $dosen->id,
            'user_id' => $dosen->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
            'status_konfirmasi' => 'Pending',
        ]);

        Livewire::actingAs($kaprodi)
            ->test(\App\Livewire\RpsList::class)
            ->call('openKonfirmasiModal', $rps->id)
            ->set('konfirmasiStatus', 'Ditolak')
            ->set('konfirmasiCatatan', 'Tolong perbaiki pustaka dan bobot tugas.')
            ->call('saveKonfirmasi');

        $rps->refresh();
        $this->assertEquals('Ditolak', $rps->status_konfirmasi);
        $this->assertEquals('Tolong perbaiki pustaka dan bobot tugas.', $rps->catatan_revisi);
        $this->assertEquals(1, $rps->jumlah_revisi);
        $this->assertDatabaseHas('rps_review_logs', [
            'rps_id' => $rps->id,
            'status' => 'Ditolak',
            'catatan' => 'Tolong perbaiki pustaka dan bobot tugas.',
        ]);
    }

    public function test_lecturer_resubmitting_updates_status_to_sudah_direvisi(): void
    {
        $dosen = User::factory()->create(['role' => 'dosen', 'level' => 0]);
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Ilmu Kesehatan', 'kode_fakultas' => 'FIKES']);
        $prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);

        $mk = MataKuliah::create(['kode_mk' => 'MK-REV2', 'nama_mk' => 'Keperawatan Medikal Bedah', 'sks' => 3, 'smt' => 2]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $dosen->id,
            'user_id' => $dosen->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
            'status_konfirmasi' => 'Ditolak',
            'catatan_revisi' => 'Mohon sesuaikan pustaka terbaru.',
        ]);

        RpsReviewLog::create([
            'rps_id' => $rps->id,
            'user_id' => $dosen->id,
            'status' => 'Ditolak',
            'catatan' => 'Mohon sesuaikan pustaka terbaru.',
        ]);

        $rps->markAsRevised($dosen, 'Dosen telah memperbarui pustaka.');

        $rps->refresh();
        $this->assertEquals('Sudah Direvisi', $rps->status_konfirmasi);
        $this->assertEquals(1, $rps->jumlah_revisi);
        $this->assertDatabaseHas('rps_review_logs', [
            'rps_id' => $rps->id,
            'status' => 'Sudah Direvisi',
            'catatan' => 'Dosen telah memperbarui pustaka.',
        ]);
    }

    public function test_rps_list_filter_status_sudah_direvisi(): void
    {
        $kaprodi = User::factory()->create(['role' => 'Kaprodi', 'level' => 2]);
        $fakultas = Fakultas::create(['nama_fakultas' => 'FIKES', 'kode_fakultas' => 'FIKES']);
        $prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kaprodi->profil()->create(['nik' => '12345679', 'prodi' => 'S1 Keperawatan', 'fakultas' => 'FIKES', 'jabatan_struktural' => 'Kaprodi']);

        $mk1 = MataKuliah::create(['kode_mk' => 'MK-A', 'nama_mk' => 'Mata Kuliah A', 'sks' => 2, 'smt' => 1]);
        $mk2 = MataKuliah::create(['kode_mk' => 'MK-B', 'nama_mk' => 'Mata Kuliah B', 'sks' => 2, 'smt' => 1]);

        $rps1 = Rps::create([
            'kode_mk' => $mk1->kode_mk,
            'koordinator_id' => $kaprodi->id,
            'user_id' => $kaprodi->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
            'status_konfirmasi' => 'Sudah Direvisi',
        ]);

        $rps2 = Rps::create([
            'kode_mk' => $mk2->kode_mk,
            'koordinator_id' => $kaprodi->id,
            'user_id' => $kaprodi->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
            'status_konfirmasi' => 'Disetujui',
        ]);

        $component = Livewire::actingAs($kaprodi)
            ->test(\App\Livewire\RpsList::class)
            ->set('filterStatus', 'Sudah Direvisi');

        $filteredKodes = collect($component->viewData('rpsList')->items())->pluck('kode_mk')->toArray();
        $this->assertContains('MK-A', $filteredKodes);
        $this->assertNotContains('MK-B', $filteredKodes);
    }
}
