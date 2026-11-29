<?php

namespace Tests\Feature;

use App\Livewire\MataKuliahManager;
use App\Models\DosenProfil;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class MataKuliahTest extends TestCase
{
    use RefreshDatabase;

    private $user;

    private $kurikulum;

    private $mataKuliah;

    protected function setUp(): void
    {
        parent::setUp();

        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
        ]);

        $this->kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Informatika 2026',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $this->user = User::factory()->create([
            'role' => 'Kaprodi',
        ]);

        DosenProfil::create([
            'user_id' => $this->user->id,
            'nik' => '123456',
            'nidn' => '123456',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
        ]);

        $this->mataKuliah = MataKuliah::create([
            'kurikulum_id' => $this->kurikulum->id,
            'kode_mk' => 'INF101',
            'nama_mk' => 'Algoritma Pemrograman',
            'deskripsi' => 'Dasar pemrograman',
            'sks' => 3,
            'smt' => 1,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'prodi' => 'S1 Informatika',
            'is_pilihan' => false,
        ]);
    }

    public function test_kaprodi_can_toggle_is_pilihan_of_mata_kuliah(): void
    {
        $this->actingAs($this->user);

        $this->assertFalse($this->mataKuliah->is_pilihan);

        Livewire::test(MataKuliahManager::class)
            ->call('togglePilihan', $this->mataKuliah->id);

        $this->assertTrue($this->mataKuliah->fresh()->is_pilihan);

        Livewire::test(MataKuliahManager::class)
            ->call('togglePilihan', $this->mataKuliah->id);

        $this->assertFalse($this->mataKuliah->fresh()->is_pilihan);
    }

    public function test_kaprodi_can_create_mata_kuliah_as_pilihan(): void
    {
        $this->actingAs($this->user);

        Livewire::test(MataKuliahManager::class)
            ->set('kode_mk', 'INF102')
            ->set('nama_mk', 'Kecerdasan Buatan')
            ->set('deskripsi', 'Pengenalan AI')
            ->set('sks', 3)
            ->set('smt', 5)
            ->set('sks_teori', 3)
            ->set('sks_praktik', 0)
            ->set('is_pilihan', true)
            ->call('save');

        $createdMk = MataKuliah::where('kode_mk', 'INF102')->first();
        $this->assertNotNull($createdMk);
        $this->assertTrue($createdMk->is_pilihan);
    }

    public function test_kaprodi_can_edit_and_change_is_pilihan(): void
    {
        $this->actingAs($this->user);

        $this->assertFalse($this->mataKuliah->is_pilihan);

        Livewire::test(MataKuliahManager::class)
            ->call('edit', $this->mataKuliah->id)
            ->assertSet('is_pilihan', false)
            ->set('is_pilihan', true)
            ->call('save');

        $this->assertTrue($this->mataKuliah->fresh()->is_pilihan);
    }

    public function test_non_kaprodi_cannot_toggle_is_pilihan(): void
    {
        $dosen = User::factory()->create([
            'role' => 'dosen',
        ]);

        DosenProfil::create([
            'user_id' => $dosen->id,
            'nik' => '789012',
            'nidn' => '789012',
            'prodi' => 'S1 Informatika',
            'fakultas' => 'Fakultas Sains dan Teknologi',
        ]);

        $this->actingAs($dosen);

        $this->assertFalse($this->mataKuliah->is_pilihan);

        Livewire::test(MataKuliahManager::class)
            ->call('togglePilihan', $this->mataKuliah->id)
            ->assertStatus(403);

        $this->assertFalse($this->mataKuliah->fresh()->is_pilihan);
    }
}
