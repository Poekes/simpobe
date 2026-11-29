<?php

namespace App\Livewire;

use App\Models\Kurikulum;
use App\Models\Prodi;
use Illuminate\Support\Facades\Auth;
use Livewire\Component;

class KurikulumManager extends Component
{
    public $kurikulums = [];

    public $selected_id;

    public $nama_kurikulum;

    public $tahun;

    public $is_aktif = true;

    public $deskripsi;

    public $prodi_id;

    public $prodi;

    public bool $isAdmin = false;

    public ?int $filterProdiId = null;

    public $confirmingItemAddEdit = false;

    public $confirmingItemDeletion = false;

    public array $selectedIds = [];

    public bool $selectAll = false;

    public bool $confirmingBulkDeletion = false;

    public function getVisibleIds(): array
    {
        $query = Kurikulum::query();
        if (! $this->isAdmin) {
            $query->where('prodi_id', $this->prodi_id);
        } elseif ($this->filterProdiId) {
            $query->where('prodi_id', $this->filterProdiId);
        }

        return $query
            ->pluck('id')
            ->map(fn ($id) => (string) $id)
            ->toArray();
    }

    public function updatedSelectAll($value): void
    {
        if ($value) {
            $this->selectedIds = $this->getVisibleIds();
        } else {
            $this->selectedIds = [];
        }
    }

    public function updatedSelectedIds(): void
    {
        $visibleIds = $this->getVisibleIds();
        if (count($visibleIds) > 0 && count(array_intersect($visibleIds, $this->selectedIds)) === count($visibleIds)) {
            $this->selectAll = true;
        } else {
            $this->selectAll = false;
        }
    }

    public function confirmBulkDeletion(): void
    {
        abort_if(! Auth::user()->isKaprodiOrSetara(), 403);
        $this->confirmingBulkDeletion = true;
    }

    public function deleteSelected(): void
    {
        abort_if(! Auth::user()->isKaprodiOrSetara(), 403);
        if (! empty($this->selectedIds)) {
            Kurikulum::where('prodi_id', $this->prodi_id)
                ->whereIn('id', $this->selectedIds)
                ->delete();
            $this->selectedIds = [];
            $this->selectAll = false;
            $this->confirmingBulkDeletion = false;
            session()->flash('message', 'Data kurikulum terpilih berhasil dihapus.');
        }
    }

    protected array $validationAttributes = [
        'prodi_id' => 'Program Studi',
    ];

    protected function rules(): array
    {
        return [
            'nama_kurikulum' => 'required|string|max:100',
            'tahun' => 'required|integer|min:2000|max:2099',
            'is_aktif' => 'boolean',
            'deskripsi' => 'nullable|string',
            'prodi_id' => 'required|exists:prodi,id',
        ];
    }

    public function mount(): void
    {
        $user = Auth::user();
        $this->isAdmin = (int) $user->level === 1;

        $this->prodi = $user->profil->prodi ?? null;

        $prodi = Prodi::findByNameFlexible($this->prodi);

        $this->prodi_id = $prodi?->id;
    }

    public function render(): \Illuminate\View\View
    {
        $query = Kurikulum::with('prodi')->orderBy('tahun', 'desc');

        if (! $this->isAdmin) {
            // Dosen/Kaprodi: hanya kurikulum prodinya sendiri
            $query->where('prodi_id', $this->prodi_id);
        } elseif ($this->filterProdiId) {
            // Admin dengan filter prodi tertentu
            $query->where('prodi_id', $this->filterProdiId);
        }
        // else: admin tanpa filter → semua kurikulum

        $this->kurikulums = $query->get();

        return view('livewire.kurikulum-manager', [
            'allProdis' => $this->isAdmin ? Prodi::orderBy('nama_prodi')->get() : collect(),
        ])->layout('layouts.app');
    }

    public function showModal(): void
    {
        $this->resetInputFields();

        // Bagi Kaprodi (level = 0), set otomatis prodi_id sesuai profile
        // Bagi Admin (level = 1), default null untuk memilih di form
        if (! $this->isAdmin) {
            $user = Auth::user();
            $this->prodi = $user->profil->prodi ?? null;
            $prodi = Prodi::findByNameFlexible($this->prodi);
            $this->prodi_id = $prodi?->id;
        } else {
            $this->prodi_id = null;
        }

        $this->confirmingItemAddEdit = true;
    }

    private function resetInputFields(): void
    {
        $this->selected_id = null;
        $this->nama_kurikulum = '';
        $this->tahun = 2023;
        $this->is_aktif = true;
        $this->deskripsi = '';
    }

    public function save(): void
    {
        $this->validate();

        Kurikulum::updateOrCreate(
            ['id' => $this->selected_id],
            [
                'prodi_id' => $this->prodi_id,
                'nama_kurikulum' => $this->nama_kurikulum,
                'tahun' => $this->tahun,
                'is_aktif' => $this->is_aktif,
                'deskripsi' => $this->deskripsi,
            ]
        );

        $this->confirmingItemAddEdit = false;
        $this->resetInputFields();
        session()->flash('message', 'Data kurikulum berhasil disimpan.');
    }

    public function edit(int $id): void
    {
        $item = $this->isAdmin
            ? Kurikulum::findOrFail($id)
            : Kurikulum::where('prodi_id', $this->prodi_id)->findOrFail($id);

        $this->selected_id = $id;
        $this->nama_kurikulum = $item->nama_kurikulum;
        $this->tahun = $item->tahun;
        $this->is_aktif = $item->is_aktif;
        $this->deskripsi = $item->deskripsi;
        $this->prodi_id = $item->prodi_id;
        $this->confirmingItemAddEdit = true;
    }

    public function toggleAktif(int $id): void
    {
        $item = $this->isAdmin
            ? Kurikulum::findOrFail($id)
            : Kurikulum::where('prodi_id', $this->prodi_id)->findOrFail($id);

        $item->update(['is_aktif' => ! $item->is_aktif]);
        session()->flash('message', 'Status kurikulum berhasil diubah.');
    }

    public function confirmDelete(int $id): void
    {
        $this->selected_id = $id;
        $this->confirmingItemDeletion = true;
    }

    public function delete(): void
    {
        $query = Kurikulum::where('id', $this->selected_id);
        if (! $this->isAdmin) {
            $query->where('prodi_id', $this->prodi_id);
        }
        $query->delete();

        $this->confirmingItemDeletion = false;
        session()->flash('message', 'Kurikulum berhasil dihapus.');
    }
}
