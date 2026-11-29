<?php

namespace Tests\Feature;

use App\Livewire\RpsList;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\RpsDetail;
use App\Models\RpsTugas;
use App\Models\RpsUjian;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class RpsDuplicateTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_duplicate_rps_with_all_relations(): void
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
            'deskripsi' => 'Deskripsi RPS testing',
            'bahan_kajian' => ['Bahan 1', 'Bahan 2'],
            'pustaka' => ['Buku A', 'Buku B'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // Attach lecturers (pengampu)
        $dosenLain = User::factory()->create();
        $rps->pengampu()->attach([$user->id, $dosenLain->id]);

        // Add RpsDetail
        $detail = RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => '2026-06-19 08:00 - 10:00',
            'sub_cpmk' => 'SUB-CPMK-1',
            'indikator' => 'Memahami konsep dasar',
            'metode_penilaian' => 'Tugas',
            'metode_pembelajaran' => 'Diskusi',
            'pengalaman_belajar' => 'Membaca',
            'pustaka' => 'Buku A',
            'bobot' => 5,
            'pengampu_id' => $user->id,
        ]);

        // Add RpsTugas
        $tugas = RpsTugas::create([
            'rps_id' => $rps->id,
            'pertemuan' => [1],
            'tujuan' => 'Melatih pemahaman',
            'uraian' => 'Tugas menulis essay',
            'kriteria' => [['dimensi' => 'Isi', 'bobot' => 100]],
        ]);

        // Add RpsUjian
        $ujianUts = RpsUjian::create([
            'rps_id' => $rps->id,
            'tipe' => 'UTS',
            'materi' => ['detail_soal' => 'Soal UTS teori'],
            'jumlah_soal' => 5,
            'tipe_soal' => 'Essay',
            'pembuat_id' => $user->id,
        ]);

        $this->actingAs($user);

        // 5. Test Livewire Component duplication trigger
        $component = Livewire::test(RpsList::class)
            ->call('showDuplicateForm', $rps->id)
            ->set('duplicateTahunAjaran', '2026/2027')
            ->set('duplicateKodeMk', $mk->kode_mk)
            ->set('duplicateKoordinatorId', $user->id)
            ->set('duplicateProdiId', $prodi->id)
            ->call('saveDuplicate')
            ->assertHasNoErrors();
        $this->assertTrue(
            in_array('message', session()->get('_flash.new') ?? []) ||
            session()->has('message')
        );

        // 6. Assertions on Database
        $this->assertCount(2, Rps::all());

        // Get the duplicated RPS
        $duplicatedRps = Rps::where('id', '!=', $rps->id)->first();
        $this->assertNotNull($duplicatedRps);

        // Verify base fields
        $this->assertEquals($mk->kode_mk, $duplicatedRps->kode_mk);
        $this->assertEquals($user->id, $duplicatedRps->koordinator_id);
        $this->assertEquals($rps->deskripsi, $duplicatedRps->deskripsi);
        $this->assertEquals($rps->bahan_kajian, $duplicatedRps->bahan_kajian);
        $this->assertEquals($rps->pustaka, $duplicatedRps->pustaka);
        $this->assertEquals($prodi->id, $duplicatedRps->prodi_id);
        $this->assertEquals('2026/2027', $duplicatedRps->tahun_ajaran);

        // Verify pengampu
        $this->assertCount(2, $duplicatedRps->pengampu);
        $this->assertEquals($rps->pengampu->pluck('id')->sort()->values()->toArray(), $duplicatedRps->pengampu->pluck('id')->sort()->values()->toArray());

        // Verify details
        $this->assertCount(1, $duplicatedRps->details);
        $duplicatedDetail = $duplicatedRps->details->first();
        $this->assertEquals($detail->minggu, $duplicatedDetail->minggu);
        $this->assertEquals($detail->pertemuan, $duplicatedDetail->pertemuan);
        $this->assertEquals($detail->waktu, $duplicatedDetail->waktu);
        $this->assertEquals($detail->sub_cpmk, $duplicatedDetail->sub_cpmk);
        $this->assertEquals($detail->indikator, $duplicatedDetail->indikator);
        $this->assertEquals($detail->metode_penilaian, $duplicatedDetail->metode_penilaian);
        $this->assertEquals($detail->bobot, $duplicatedDetail->bobot);

        // Verify tugas
        $this->assertCount(1, $duplicatedRps->tugas);
        $duplicatedTugas = $duplicatedRps->tugas->first();
        $this->assertEquals($tugas->tujuan, $duplicatedTugas->tujuan);
        $this->assertEquals($tugas->uraian, $duplicatedTugas->uraian);
        $this->assertEquals($tugas->kriteria, $duplicatedTugas->kriteria);

        // Verify ujian
        $this->assertCount(1, $duplicatedRps->ujian);
        $duplicatedUjian = $duplicatedRps->ujian->first();
        $this->assertEquals($ujianUts->tipe, $duplicatedUjian->tipe);
        $this->assertEquals($ujianUts->tipe_soal, $duplicatedUjian->tipe_soal);
        $this->assertEquals($ujianUts->jumlah_soal, $duplicatedUjian->jumlah_soal);
        $this->assertEquals($ujianUts->materi, $duplicatedUjian->materi);
    }
}
