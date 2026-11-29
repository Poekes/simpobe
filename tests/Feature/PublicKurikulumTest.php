<?php

namespace Tests\Feature;

use App\Livewire\PublicKurikulumManager;
use App\Models\Cpl;
use App\Models\Fakultas;
use App\Models\Kurikulum;
use App\Models\Prodi;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Livewire\Livewire;
use Tests\TestCase;

class PublicKurikulumTest extends TestCase
{
    use RefreshDatabase;

    public function test_public_kurikulum_page_can_be_accessed_without_login(): void
    {
        $response = $this->get('/informasi-kurikulum');

        $response->assertStatus(200);
        $response->assertSee('Informasi Kurikulum OBE');
    }

    public function test_public_kurikulum_livewire_component_renders_correctly(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
        ]);

        $kurikulum = Kurikulum::create([
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum OBE - S1 Informatika',
            'is_aktif' => true,
            'deskripsi' => 'Deskripsi Test',
        ]);

        Livewire::test(PublicKurikulumManager::class)
            ->assertSet('kurikulumId', $kurikulum->id)
            ->assertSet('activeTab', 'pl')
            ->assertSee('S1 Informatika')
            ->call('switchTab', 'cpl')
            ->assertSet('activeTab', 'cpl')
            ->call('switchTab', 'mata-kuliah')
            ->assertSet('activeTab', 'mata-kuliah');
    }

    public function test_public_kurikulum_scopes_data_strictly_by_kurikulum(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'S1 Informatika',
            'kode_prodi' => 'INF-S1',
            'jenjang' => 'S1',
        ]);

        $kurikulumA = Kurikulum::create([
            'tahun' => 2023,
            'nama_kurikulum' => 'Kurikulum OBE 2023',
            'is_aktif' => false,
        ]);

        $kurikulumB = Kurikulum::create([
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum OBE 2026',
            'is_aktif' => true,
        ]);

        Cpl::create([
            'kurikulum_id' => $kurikulumA->id,
            'prodi' => 'S1 Informatika',
            'kode_cpl' => 'CPL01',
            'deskripsi_cpl' => 'Deskripsi CPL Kurikulum 2023',
        ]);

        Cpl::create([
            'kurikulum_id' => $kurikulumB->id,
            'prodi' => 'S1 Informatika',
            'kode_cpl' => 'CPL01',
            'deskripsi_cpl' => 'Deskripsi CPL Kurikulum 2026',
        ]);

        Livewire::test(PublicKurikulumManager::class)
            ->set('kurikulumId', $kurikulumA->id)
            ->call('switchTab', 'cpl')
            ->assertSee('Deskripsi CPL Kurikulum 2023')
            ->assertDontSee('Deskripsi CPL Kurikulum 2026');

        Livewire::test(PublicKurikulumManager::class)
            ->set('kurikulumId', $kurikulumB->id)
            ->call('switchTab', 'cpl')
            ->assertSee('Deskripsi CPL Kurikulum 2026')
            ->assertDontSee('Deskripsi CPL Kurikulum 2023');
    }
}
