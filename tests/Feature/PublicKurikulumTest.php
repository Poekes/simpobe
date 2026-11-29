<?php

namespace Tests\Feature;

use App\Livewire\PublicKurikulumManager;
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
            'nama_fakultas' => 'Fakultas Ilmu Kesehatan',
            'kode_fakultas' => 'FIKES',
        ]);

        $prodi = Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'Informatika Test',
            'kode_prodi' => 'INF-TEST',
            'jenjang' => 'S1',
        ]);

        $kurikulum = Kurikulum::create([
            'prodi_id' => $prodi->id,
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum OBE 2026 Test',
            'is_aktif' => true,
            'deskripsi' => 'Deskripsi Test',
        ]);

        Livewire::test(PublicKurikulumManager::class)
            ->set('prodiId', $prodi->id)
            ->assertSet('prodiId', $prodi->id)
            ->assertSet('kurikulumId', $kurikulum->id)
            ->assertSet('activeTab', 'pl')
            ->call('switchTab', 'cpl')
            ->assertSet('activeTab', 'cpl')
            ->call('switchTab', 'mata-kuliah')
            ->assertSet('activeTab', 'mata-kuliah');
    }

    public function test_public_kurikulum_scopes_data_strictly_by_prodi_and_kurikulum(): void
    {
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Kesehatan',
            'kode_fakultas' => 'FKES',
        ]);

        $prodiA = Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'Prodi Alpha',
            'kode_prodi' => 'ALPHA',
            'jenjang' => 'S1',
        ]);

        $prodiB = Prodi::create([
            'fakultas_id' => $fakultas->id,
            'nama_prodi' => 'Prodi Beta',
            'kode_prodi' => 'BETA',
            'jenjang' => 'S1',
        ]);

        $kurikulumA = Kurikulum::create([
            'prodi_id' => $prodiA->id,
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum Alpha',
            'is_aktif' => true,
        ]);

        $kurikulumB = Kurikulum::create([
            'prodi_id' => $prodiB->id,
            'tahun' => 2026,
            'nama_kurikulum' => 'Kurikulum Beta',
            'is_aktif' => true,
        ]);

        // CPL for Alpha
        \App\Models\Cpl::create([
            'kurikulum_id' => $kurikulumA->id,
            'prodi' => 'Prodi Alpha',
            'kode_cpl' => 'CPL01',
            'deskripsi_cpl' => 'Deskripsi CPL Alpha',
        ]);

        // CPL for Beta with same kode_cpl CPL01
        \App\Models\Cpl::create([
            'kurikulum_id' => $kurikulumB->id,
            'prodi' => 'Prodi Beta',
            'kode_cpl' => 'CPL01',
            'deskripsi_cpl' => 'Deskripsi CPL Beta',
        ]);

        // When viewing Alpha, must ONLY see Alpha CPL
        Livewire::test(PublicKurikulumManager::class)
            ->set('prodiId', $prodiA->id)
            ->call('switchTab', 'cpl')
            ->assertSee('Deskripsi CPL Alpha')
            ->assertDontSee('Deskripsi CPL Beta');

        // When viewing Beta, must ONLY see Beta CPL
        Livewire::test(PublicKurikulumManager::class)
            ->set('prodiId', $prodiB->id)
            ->call('switchTab', 'cpl')
            ->assertSee('Deskripsi CPL Beta')
            ->assertDontSee('Deskripsi CPL Alpha');
    }
}
