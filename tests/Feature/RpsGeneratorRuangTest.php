<?php

namespace Tests\Feature;

use App\Livewire\RpsManager;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class RpsGeneratorRuangTest extends TestCase
{
    use RefreshDatabase;

    public function test_generator_jadwal_mingguan_includes_ruang_in_waktu(): void
    {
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
            'kode_mk' => 'MK205',
            'nama_mk' => 'Pemrograman Web',
            'sks' => 3,
            'smt' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class)
            ->set('startDate', '2026-09-01')
            ->set('classCount', 2)
            ->set('classSchedules.0.name', 'A')
            ->set('classSchedules.0.day_offset', 0)
            ->set('classSchedules.0.start_time', '08:00')
            ->set('classSchedules.0.end_time', '09:40')
            ->set('classSchedules.0.ruang', 'Lab 101')
            ->set('classSchedules.1.name', 'B')
            ->set('classSchedules.1.day_offset', 1)
            ->set('classSchedules.1.start_time', '10:00')
            ->set('classSchedules.1.end_time', '11:40')
            ->set('classSchedules.1.ruang', 'Ruang 202')
            ->call('generateManual');

        $weeklyPlans = $component->get('weeklyPlans');

        $this->assertCount(16, $weeklyPlans);
        $waktuPertemuan1 = $weeklyPlans[0]['waktu'];

        $this->assertStringContainsString('Kelas A:', $waktuPertemuan1);
        $this->assertStringContainsString('Lab 101', $waktuPertemuan1);
        $this->assertStringContainsString('Kelas B:', $waktuPertemuan1);
        $this->assertStringContainsString('Ruang 202', $waktuPertemuan1);
    }

    public function test_generator_otomatis_button_populates_schedule_and_dummy_data(): void
    {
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

        $this->actingAs($user);

        $component = Livewire::test(RpsManager::class)
            ->set('startDate', '2026-09-01')
            ->set('classCount', 1)
            ->set('classSchedules.0.name', 'A')
            ->set('classSchedules.0.ruang', 'Lab Cyber')
            ->call('generateOtomatis');

        $weeklyPlans = $component->get('weeklyPlans');
        $this->assertCount(16, $weeklyPlans);
        $this->assertStringContainsString('Lab Cyber', $weeklyPlans[0]['waktu']);
        $this->assertTrue($component->get('isiDummy'));
    }

    public function test_pustaka_utama_integrasi_penelitian_dan_pkm_per_item(): void
    {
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
            'kode_mk' => 'MK301',
            'nama_mk' => 'Kecerdasan Buatan',
            'sks' => 3,
            'smt' => 5,
            'sks_teori' => 3,
            'sks_praktik' => 0,
            'kurikulum_id' => $kurikulum->id,
            'prodi' => 'Informatika',
        ]);

        $this->actingAs($user);

        Livewire::test(RpsManager::class)
            ->set('kode_mk', 'MK301')
            ->set('koordinator_id', $user->id)
            ->set('tahun_ajaran', '2025/2026')
            ->set('pustaka.0.text', 'Jurnal Penelitian AI 2025')
            ->set('pustaka.0.is_penelitian', true)
            ->set('pustaka.0.is_pkm', false)
            ->call('save');

        $rps = Rps::where('kode_mk', 'MK301')->first();
        $this->assertNotNull($rps);
        $this->assertTrue((bool) $rps->integrasi_penelitian);
        $this->assertFalse((bool) $rps->integrasi_pkm);
        $this->assertStringContainsString('Hasil Penelitian', json_encode($rps->pustaka));
    }
}
