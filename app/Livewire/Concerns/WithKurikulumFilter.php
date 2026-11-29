<?php

namespace App\Livewire\Concerns;

use App\Models\Kurikulum;
use App\Models\Prodi;
use Illuminate\Support\Facades\Auth;

trait WithKurikulumFilter
{
    public ?int $kurikulumId = null;

    public array $selectedIds = [];

    public bool $selectAll = false;

    public bool $confirmingBulkDeletion = false;

    public function getProdiId(): ?int
    {
        $prodiName = Auth::user()->profil->prodi ?? null;
        if (! $prodiName || $prodiName === 'Kosong') {
            return Prodi::first()?->id;
        }

        $prodi = Prodi::findByNameFlexible($prodiName);

        return $prodi?->id ?? Prodi::first()?->id;
    }

    public function getKurikulumList()
    {
        $prodiId = $this->getProdiId();
        if (! $prodiId) {
            return Kurikulum::with('prodi')->orderBy('tahun', 'desc')->get();
        }

        return Kurikulum::with('prodi')->where('prodi_id', $prodiId)
            ->orderBy('tahun', 'desc')
            ->get();
    }

    public function initKurikulumFilter(): void
    {
        $list = $this->getKurikulumList();

        // Find latest active one
        $default = $list->where('is_aktif', true)->first();
        if (! $default) {
            $default = $list->first();
        }

        $this->kurikulumId = $default?->id;
    }

    public function updatedKurikulumId(): void
    {
        $this->selectedIds = [];
        $this->selectAll = false;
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
            $modelClass = $this->getModelClass();
            $modelClass::where('kurikulum_id', $this->kurikulumId)
                ->whereIn('id', $this->selectedIds)
                ->delete();

            $this->selectedIds = [];
            $this->selectAll = false;
            $this->confirmingBulkDeletion = false;
            session()->flash('message', 'Data terpilih berhasil dihapus.');
        }
    }

    public function getVisibleIds(): array
    {
        $modelClass = $this->getModelClass();
        $query = $modelClass::where('kurikulum_id', $this->kurikulumId);

        $prodiName = Auth::user()->profil->prodi ?? null;
        if (empty($prodiName) || $prodiName === 'Kosong') {
            $query->where(function ($q) {
                $q->whereNull('prodi')
                    ->orWhere('prodi', '')
                    ->orWhere('prodi', 'Kosong');
            });
        } else {
            $matchedProdi = Prodi::findByNameFlexible($prodiName);
            $cleanName = trim(preg_replace('/^(S1|S2|D3|D4|Profesi)\s+/i', '', $prodiName));
            $prodiVariants = array_unique(array_filter([
                $prodiName,
                $matchedProdi?->nama_prodi,
                $cleanName,
                'S1 '.$cleanName,
            ]));
            $query->whereIn('prodi', $prodiVariants);
        }

        $searchProp = property_exists($this, 'search') ? 'search' : (property_exists($this, 'search_table') ? 'search_table' : null);
        if ($searchProp && ! empty($this->$searchProp)) {
            $search = $this->$searchProp;
            $searchable = $this->getSearchableFields();
            $query->where(function ($q) use ($search, $searchable) {
                foreach ($searchable as $index => $field) {
                    if ($index === 0) {
                        $q->where($field, 'like', '%'.$search.'%');
                    } else {
                        $q->orWhere($field, 'like', '%'.$search.'%');
                    }
                }
            });
        }

        return $query->pluck('id')->map(fn ($id) => (string) $id)->toArray();
    }
}
