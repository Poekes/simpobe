<?php

namespace App\Livewire\Profile;

use App\Models\Fakultas;
use App\Models\Prodi;
use Illuminate\Contracts\View\View;
use Illuminate\Support\Facades\Auth;
use Laravel\Jetstream\Http\Livewire\UpdateProfileInformationForm as BaseComponent;

class UpdateProfileInformationForm extends BaseComponent
{
    public bool $showCustomJabatan = false;

    /**
     * Prepare the component.
     */
    public function mount(): void
    {
        parent::mount();

        $user = Auth::user();
        $profil = $user->profil;

        $fields = [
            'nik' => '',
            'nidn' => '',
            'gelar_depan' => '',
            'gelar_belakang' => '',
            'fakultas' => '',
            'prodi' => '',
            'jabatan_fungsional' => '',
            'jabatan_struktural' => '',
        ];

        foreach ($fields as $key => $default) {
            $this->state[$key] = $profil ? ($profil->{$key} ?? $default) : $default;
        }

        $predefinedJabatan = ['Rektor', 'Dekan', 'Kaprodi', 'Sekprodi', ''];
        if ($profil && ! in_array($profil->jabatan_struktural, $predefinedJabatan, true)) {
            $this->showCustomJabatan = true;
        }
    }

    /**
     * Handle state changes.
     */
    public function updated(string $name, mixed $value): void
    {
        if ($name === 'state.fakultas' && ($this->state['prodi'] ?? '') !== 'Kosong') {
            $this->state['prodi'] = '';
        }
    }

    /**
     * Check if a custom structural position needs to be input.
     */
    public function checkJabatan(): void
    {
        if (($this->state['jabatan_struktural'] ?? '') === 'Lainnya') {
            $this->showCustomJabatan = true;
            $this->state['jabatan_struktural'] = '';
        }
    }

    /**
     * Cancel custom position input.
     */
    public function cancelCustomJabatan(): void
    {
        $this->showCustomJabatan = false;
        $this->state['jabatan_struktural'] = '';
    }

    /**
     * Render the component.
     */
    public function render(): View
    {
        $listFakultas = Fakultas::orderBy('nama_fakultas', 'asc')->get();
        $listProdi = collect();

        $selectedFakultas = $this->state['fakultas'] ?? null;
        if ($selectedFakultas) {
            $f = Fakultas::where('nama_fakultas', $selectedFakultas)->first();
            if ($f) {
                $listProdi = Prodi::where('fakultas_id', $f->id)->orderBy('nama_prodi', 'asc')->get();
            }
        }

        return view('profile.update-profile-information-form', [
            'listFakultas' => $listFakultas,
            'listProdi' => $listProdi,
        ]);
    }
}
