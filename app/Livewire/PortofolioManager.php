<?php

namespace App\Livewire;

use App\Models\Portofolio;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Livewire\Component;
use Livewire\WithPagination;

class PortofolioManager extends Component
{
    use WithPagination;

    public string $search = '';

    public string $filterTahun = '';

    protected $paginationTheme = 'tailwind';

    public function updatingSearch(): void
    {
        $this->resetPage();
    }

    public function updatingFilterTahun(): void
    {
        $this->resetPage();
    }

    public function render(): \Illuminate\View\View
    {
        $prodiUser = Auth::user()->profil->prodi ?? null;

        $list_tahun = DB::table('penilaian_komponens')
            ->join('mata_kuliah', 'mata_kuliah.kode_mk', '=', 'penilaian_komponens.kode_mk')
            ->where('mata_kuliah.prodi', $prodiUser)
            ->distinct()
            ->orderBy('penilaian_komponens.tahun_akademik', 'desc')
            ->pluck('penilaian_komponens.tahun_akademik');

        $query = DB::table('mata_kuliah')
            ->join('penilaian_komponens', 'mata_kuliah.kode_mk', '=', 'penilaian_komponens.kode_mk')
            ->where('mata_kuliah.prodi', $prodiUser)
            ->when($this->filterTahun, fn ($q) => $q->where('penilaian_komponens.tahun_akademik', $this->filterTahun))
            ->when($this->search, function ($q) {
                $q->where(function ($sub) {
                    $sub->where('mata_kuliah.nama_mk', 'like', '%'.$this->search.'%')
                        ->orWhere('mata_kuliah.kode_mk', 'like', '%'.$this->search.'%');
                });
            })
            ->select(
                'mata_kuliah.nama_mk',
                'mata_kuliah.kode_mk',
                'penilaian_komponens.tahun_akademik',
                'penilaian_komponens.smt as semester',
                'mata_kuliah.prodi'
            )
            ->distinct()
            ->orderBy('penilaian_komponens.tahun_akademik', 'desc')
            ->orderBy('mata_kuliah.kode_mk', 'asc');

        $data_portofolio = $query->paginate(15);

        // Map each paginated item to add portfolio info
        $data_portofolio->getCollection()->transform(function ($item) {
            $portofolio = Portofolio::where('kode_mk', $item->kode_mk)->first();

            if ($portofolio) {
                $item->hasPortofolio = true;
                $item->angkatan = $portofolio->angkatan;
                $item->is_penelitian = ! empty($portofolio->integrasi_penelitian);
                $item->is_pengabmas = ! empty($portofolio->integrasi_pengabmas);
            } else {
                $item->hasPortofolio = false;
                $item->angkatan = null;
                $item->is_penelitian = false;
                $item->is_pengabmas = false;
            }

            return $item;
        });

        return view('livewire.portofolio-manager', [
            'data_portofolio' => $data_portofolio,
            'list_tahun' => $list_tahun,
        ]);
    }
}
