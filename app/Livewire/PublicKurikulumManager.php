<?php

namespace App\Livewire;

use App\Models\BahanKajian;
use App\Models\BkMk;
use App\Models\Cpl;
use App\Models\CplBk;
use App\Models\CplBkMk;
use App\Models\CplMk;
use App\Models\CplPl;
use App\Models\Cpmk;
use App\Models\Kurikulum;
use App\Models\MataKuliah;
use App\Models\MetodePenilaian;
use App\Models\Prodi;
use App\Models\ProfilLulusan;
use App\Models\RelasiCapaian;
use App\Models\SubCpmk;
use Illuminate\View\View;
use Livewire\Component;

class PublicKurikulumManager extends Component
{
    public ?int $prodiId = null;

    public ?int $kurikulumId = null;

    public string $activeTab = 'pl';

    public string $search = '';

    public array $tabs = [
        'pl' => 'Profil Lulusan (PL)',
        'cpl' => 'CPL Prodi',
        'cpl-pl' => 'Pemetaan CPL - PL',
        'bk' => 'Bahan Kajian (BK)',
        'cpl-bk' => 'Pemetaan CPL - BK',
        'mata-kuliah' => 'Mata Kuliah',
        'bk-mk' => 'Pemetaan BK - MK',
        'cpl-mk' => 'Pemetaan CPL - MK',
        'cplbk-mk' => 'Pemetaan CPL & BK - MK',
        'cpmk' => 'CPMK',
        'sub-cpmk' => 'Sub CPMK',
        'relasi' => 'Relasi Capaian',
        'metodepenilaian' => 'Metode Penilaian',
    ];

    public function mount(): void
    {
        $firstProdi = Prodi::orderBy('nama_prodi')->first();
        if ($firstProdi) {
            $this->prodiId = $firstProdi->id;
            $this->updateKurikulum();
        }
    }

    public function updatedProdiId(): void
    {
        $this->updateKurikulum();
        $this->search = '';
    }

    public function updatedKurikulumId(): void
    {
        $this->search = '';
    }

    public function updatedActiveTab(): void
    {
        $this->search = '';
    }

    public function switchTab(string $tab): void
    {
        if (array_key_exists($tab, $this->tabs)) {
            $this->activeTab = $tab;
            $this->search = '';
        }
    }

    private function updateKurikulum(): void
    {
        if (! $this->prodiId) {
            $this->kurikulumId = null;

            return;
        }

        $list = Kurikulum::where('prodi_id', $this->prodiId)
            ->orderBy('tahun', 'desc')
            ->get();

        $aktif = $list->where('is_aktif', true)->first() ?? $list->first();
        $this->kurikulumId = $aktif?->id;
    }

    public function render(): View
    {
        $prodis = Prodi::orderBy('nama_prodi')->get();
        $selectedProdi = $this->prodiId ? Prodi::find($this->prodiId) : null;
        $prodiName = $selectedProdi?->nama_prodi;

        $kurikulums = $this->prodiId
            ? Kurikulum::where('prodi_id', $this->prodiId)->orderBy('tahun', 'desc')->get()
            : collect();

        $data = $this->getTabData($selectedProdi);

        return view('livewire.public-kurikulum-manager', [
            'prodis' => $prodis,
            'kurikulums' => $kurikulums,
            'selectedProdi' => $selectedProdi,
            'data' => $data,
        ])->layout('layouts.guest');
    }

    private function getTabData(?Prodi $selectedProdi)
    {
        if (! $this->kurikulumId) {
            return collect();
        }

        $search = trim($this->search);
        $kurikulumId = $this->kurikulumId;
        $prodiName = $selectedProdi?->nama_prodi;
        $prodiKode = $selectedProdi?->kode_prodi;

        $applyConstraint = function ($query) use ($kurikulumId, $prodiName, $prodiKode) {
            $query->where('kurikulum_id', $kurikulumId);
            if ($prodiName) {
                $query->where(function ($sub) use ($prodiName, $prodiKode) {
                    $sub->whereNull('prodi')
                        ->orWhere('prodi', '')
                        ->orWhere('prodi', $prodiName);
                    if ($prodiKode) {
                        $sub->orWhere('prodi', $prodiKode);
                    }
                });
            }

            return $query;
        };

        return match ($this->activeTab) {
            'pl' => ProfilLulusan::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_pl', 'like', "%{$search}%")
                        ->orWhere('deskripsi_pl', 'like', "%{$search}%")
                        ->orWhere('profesi', 'like', "%{$search}%");
                }))
                ->orderBy('kode_pl')
                ->get(),

            'cpl' => Cpl::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('deskripsi_cpl', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpl')
                ->get(),

            'cpl-pl' => CplPl::query()
                ->with([
                    'cpl' => fn ($q) => $applyConstraint($q),
                    'pl' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('kode_pl', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpl')
                ->get(),

            'bk' => BahanKajian::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_bk', 'like', "%{$search}%")
                        ->orWhere('bahan_kajian', 'like', "%{$search}%")
                        ->orWhere('deskripsi', 'like', "%{$search}%");
                }))
                ->orderBy('kode_bk')
                ->get(),

            'cpl-bk' => CplBk::query()
                ->with([
                    'cpl' => fn ($q) => $applyConstraint($q),
                    'bahanKajian' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('kode_bk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpl')
                ->get(),

            'mata-kuliah' => MataKuliah::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_mk', 'like', "%{$search}%")
                        ->orWhere('nama_mk', 'like', "%{$search}%");
                }))
                ->orderBy('smt')
                ->orderBy('kode_mk')
                ->get(),

            'bk-mk' => BkMk::query()
                ->with([
                    'bahanKajian' => fn ($q) => $applyConstraint($q),
                    'mataKuliah' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_bk', 'like', "%{$search}%")
                        ->orWhere('kode_mk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_bk')
                ->get(),

            'cpl-mk' => CplMk::query()
                ->with([
                    'cpl' => fn ($q) => $applyConstraint($q),
                    'mataKuliah' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('kode_mk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpl')
                ->get(),

            'cplbk-mk' => CplBkMk::query()
                ->with([
                    'cpl' => fn ($q) => $applyConstraint($q),
                    'bahanKajian' => fn ($q) => $applyConstraint($q),
                    'mataKuliah' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('kode_bk', 'like', "%{$search}%")
                        ->orWhere('kode_mk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpl')
                ->get(),

            'cpmk' => Cpmk::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_cpmk', 'like', "%{$search}%")
                        ->orWhere('deskripsi_cpmk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_cpmk')
                ->get(),

            'sub-cpmk' => SubCpmk::query()
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_sub_cpmk', 'like', "%{$search}%")
                        ->orWhere('uraian_sub_cpmk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_sub_cpmk')
                ->get(),

            'relasi' => RelasiCapaian::query()
                ->with([
                    'mataKuliah' => fn ($q) => $applyConstraint($q),
                    'cpl' => fn ($q) => $applyConstraint($q),
                    'cpmk' => fn ($q) => $applyConstraint($q),
                    'subCpmk' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_mk', 'like', "%{$search}%")
                        ->orWhere('kode_cpl', 'like', "%{$search}%")
                        ->orWhere('kode_cpmk', 'like', "%{$search}%")
                        ->orWhere('kode_sub_cpmk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_mk')
                ->get(),

            'metodepenilaian' => MetodePenilaian::query()
                ->with([
                    'mataKuliah' => fn ($q) => $applyConstraint($q),
                    'cpmk' => fn ($q) => $applyConstraint($q),
                    'subCpmk' => fn ($q) => $applyConstraint($q),
                ])
                ->tap(fn ($q) => $applyConstraint($q))
                ->when($search !== '', fn ($q) => $q->where(function ($sub) use ($search) {
                    $sub->where('kode_mk', 'like', "%{$search}%")
                        ->orWhere('kode_cpmk', 'like', "%{$search}%");
                }))
                ->orderBy('kode_mk')
                ->get(),

            default => collect(),
        };
    }
}
