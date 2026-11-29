<?php

namespace Tests\Feature;

use App\Models\Fakultas;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class RpsVerifikatorTest extends TestCase
{
    use RefreshDatabase;

    public function test_sekprodi_coordinator_is_verified_by_kaprodi_not_dekan(): void
    {
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Kesehatan', 'kode_fakultas' => 'FKES']);
        $prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);

        $kaprodi = User::factory()->create(['name' => 'Kaprodi S1 Kep', 'role' => 'Kaprodi', 'level' => 2]);
        $kaprodi->profil()->create(['nik' => '999111', 'prodi' => 'S1 Keperawatan', 'fakultas' => 'Fakultas Kesehatan', 'jabatan_struktural' => 'Kaprodi']);

        $sekprodi = User::factory()->create(['name' => 'Sekprodi S1 Kep', 'role' => 'sekprodi', 'level' => 2]);
        $sekprodi->profil()->create(['nik' => '999222', 'prodi' => 'S1 Keperawatan', 'fakultas' => 'Fakultas Kesehatan', 'jabatan_struktural' => 'Sekprodi']);

        $mk = MataKuliah::create(['kode_mk' => 'MK-SEK1', 'nama_mk' => 'Keperawatan Komunitas', 'sks' => 3, 'smt' => 4]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $sekprodi->id,
            'user_id' => $sekprodi->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $verifikator = $rps->getVerifikatorInfo();

        $this->assertEquals('kaprodi', $verifikator['role']);
        $this->assertEquals('Ketua Program Studi', $verifikator['title']);
        $this->assertEquals('Kaprodi S1 Kep', $verifikator['name']);
    }

    public function test_kaprodi_coordinator_is_verified_by_dekan(): void
    {
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Kesehatan', 'kode_fakultas' => 'FKES']);
        $prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);

        $dekan = User::factory()->create(['name' => 'Dekan Fkes', 'role' => 'Dekan', 'level' => 2]);
        $dekan->profil()->create(['nik' => '999000', 'prodi' => 'Dekanat', 'fakultas' => 'Fakultas Kesehatan', 'jabatan_struktural' => 'Dekan']);

        $kaprodi = User::factory()->create(['name' => 'Kaprodi S1 Kep', 'role' => 'Kaprodi', 'level' => 2]);
        $kaprodi->profil()->create(['nik' => '999111', 'prodi' => 'S1 Keperawatan', 'fakultas' => 'Fakultas Kesehatan', 'jabatan_struktural' => 'Kaprodi']);

        $mk = MataKuliah::create(['kode_mk' => 'MK-KAP1', 'nama_mk' => 'Manajemen Keperawatan', 'sks' => 3, 'smt' => 6]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $kaprodi->id,
            'user_id' => $kaprodi->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $verifikator = $rps->getVerifikatorInfo();

        $this->assertEquals('dekan', $verifikator['role']);
        $this->assertEquals('Dekan', $verifikator['title']);
        $this->assertEquals('Dekan Fkes', $verifikator['name']);
    }
}
