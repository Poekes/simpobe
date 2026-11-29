<?php

namespace App\Livewire;

use App\Models\Fakultas;
use App\Models\Prodi;
use App\Models\VisiMisi;
use Livewire\Component;
use Livewire\WithPagination;

class VisiMisiManager extends Component
{
    use WithPagination;

    public $search = '';

    public $confirmingVisiMisiAddition = false;

    public $confirmingVisiMisiDeletion = false;

    // Properti Form
    public $selectedId;

    public $tipe = 'Universitas';

    public $fakultas_id;

    public $prodi_id;

    public $visi;

    public $misi;

    public $tujuan;

    public $sasaran;

    protected $rules = [
        'tipe' => 'required|in:Universitas,Fakultas,Prodi',
        'fakultas_id' => 'required_if:tipe,Fakultas,Prodi',
        'prodi_id' => 'required_if:tipe,Prodi',
        'visi' => 'required',
        'misi' => 'required',
    ];

    public function updatedTipe()
    {
        if ($this->tipe === 'Universitas') {
            $this->fakultas_id = null;
            $this->prodi_id = null;
        } elseif ($this->tipe === 'Fakultas') {
            $this->prodi_id = null;
        }
    }

    public function saveVisiMisi()
    {
        $user = auth()->user();
        if ($user->level != 1) {
            $prodiUser = $user->profil->prodi ?? null;
            $fakultasUser = $user->profil->fakultas ?? null;
            $myFakultas = Fakultas::where('nama_fakultas', $fakultasUser)->first();
            $myProdi = Prodi::where('nama_prodi', $prodiUser)->first();

            if ($this->tipe === 'Fakultas') {
                $this->fakultas_id = $myFakultas?->id;
            } elseif ($this->tipe === 'Prodi') {
                $this->fakultas_id = $myFakultas?->id;
                $this->prodi_id = $myProdi?->id;
            }
        }

        $this->validate();

        VisiMisi::updateOrCreate(['id' => $this->selectedId], [
            'tipe' => $this->tipe,
            'fakultas_id' => $this->tipe !== 'Universitas' ? $this->fakultas_id : null,
            'prodi_id' => $this->tipe === 'Prodi' ? $this->prodi_id : null,
            'visi' => $this->visi,
            'misi' => $this->misi,
            'tujuan' => $this->tujuan,
            'sasaran' => $this->sasaran,
        ]);

        $this->confirmingVisiMisiAddition = false;
        $this->reset(['selectedId', 'tipe', 'fakultas_id', 'prodi_id', 'visi', 'misi', 'tujuan', 'sasaran']);
        $this->dispatch('visi-misi-modal-opened');
    }

    public function editVisiMisi(VisiMisi $vm)
    {
        $user = auth()->user();
        if ($user->level != 1) {
            $prodiUser = $user->profil->prodi ?? null;
            $fakultasUser = $user->profil->fakultas ?? null;
            $myFakultas = Fakultas::where('nama_fakultas', $fakultasUser)->first();
            $myProdi = Prodi::where('nama_prodi', $prodiUser)->first();

            $isAllowed = ($vm->tipe === 'Universitas') ||
                         ($vm->tipe === 'Fakultas' && $vm->fakultas_id == $myFakultas?->id) ||
                         ($vm->tipe === 'Prodi' && $vm->prodi_id == $myProdi?->id);

            if (! $isAllowed) {
                session()->flash('error', 'Anda tidak memiliki akses untuk mengubah visi misi ini.');

                return;
            }
        }

        $this->selectedId = $vm->id;
        $this->tipe = $vm->tipe;
        $this->fakultas_id = $vm->fakultas_id;
        $this->prodi_id = $vm->prodi_id;
        $this->visi = $vm->visi;
        $this->misi = $vm->misi;
        $this->tujuan = $vm->tujuan;
        $this->sasaran = $vm->sasaran;
        $this->confirmingVisiMisiAddition = true;
        $this->dispatch('visi-misi-modal-opened');
    }

    public function confirmVisiMisiDeletion($id)
    {
        $this->selectedId = $id;
        $this->confirmingVisiMisiDeletion = true;
    }

    public function deleteVisiMisi()
    {
        $user = auth()->user();
        $vm = VisiMisi::findOrFail($this->selectedId);

        if ($user->level != 1) {
            $prodiUser = $user->profil->prodi ?? null;
            $fakultasUser = $user->profil->fakultas ?? null;
            $myFakultas = Fakultas::where('nama_fakultas', $fakultasUser)->first();
            $myProdi = Prodi::where('nama_prodi', $prodiUser)->first();

            $isAllowed = ($vm->tipe === 'Universitas') ||
                         ($vm->tipe === 'Fakultas' && $vm->fakultas_id == $myFakultas?->id) ||
                         ($vm->tipe === 'Prodi' && $vm->prodi_id == $myProdi?->id);

            if (! $isAllowed) {
                session()->flash('error', 'Anda tidak memiliki akses untuk menghapus visi misi ini.');
                $this->confirmingVisiMisiDeletion = false;

                return;
            }
        }

        $vm->delete();
        $this->confirmingVisiMisiDeletion = false;
        session()->flash('message', 'Visi Misi berhasil dihapus.');
        $this->reset(['selectedId']);
    }

    public function render()
    {
        $user = auth()->user();
        $query = VisiMisi::query()->with(['fakultas', 'prodi']);

        if ($user->level != 1) {
            $prodiUser = $user->profil->prodi ?? null;
            $fakultasUser = $user->profil->fakultas ?? null;
            $myFakultas = Fakultas::where('nama_fakultas', $fakultasUser)->first();
            $myProdi = Prodi::where('nama_prodi', $prodiUser)->first();

            $query->where(function ($q) use ($myFakultas, $myProdi) {
                $q->where('tipe', 'Universitas')
                    ->orWhere(function ($q2) use ($myFakultas) {
                        $q2->where('tipe', 'Fakultas')
                            ->where('fakultas_id', $myFakultas?->id);
                    })
                    ->orWhere(function ($q3) use ($myProdi) {
                        $q3->where('tipe', 'Prodi')
                            ->where('prodi_id', $myProdi?->id);
                    });
            });
        }

        if ($this->search) {
            $query->where(function ($q) {
                $q->where('visi', 'like', '%'.$this->search.'%')
                    ->orWhere('misi', 'like', '%'.$this->search.'%');
            });
        }

        $listFakultas = Fakultas::orderBy('nama_fakultas');
        $listProdi = Prodi::orderBy('nama_prodi');

        if ($user->level != 1) {
            $prodiUser = $user->profil->prodi ?? null;
            $fakultasUser = $user->profil->fakultas ?? null;
            $myFakultas = Fakultas::where('nama_fakultas', $fakultasUser)->first();
            $myProdi = Prodi::where('nama_prodi', $prodiUser)->first();

            $listFakultas->where('id', $myFakultas?->id ?? 0);
            $listProdi->where('id', $myProdi?->id ?? 0);
        } else {
            if ($this->fakultas_id) {
                $listProdi->where('fakultas_id', $this->fakultas_id);
            } else {
                $listProdi = collect();
            }
        }

        return view('livewire.visi-misi-manager', [
            'visiMisis' => $query->latest()->paginate(10),
            'listFakultas' => $listFakultas->get(),
            'listProdi' => $listProdi instanceof \Illuminate\Support\Collection ? $listProdi : $listProdi->get(),
        ])->layout('layouts.app');
    }
}
