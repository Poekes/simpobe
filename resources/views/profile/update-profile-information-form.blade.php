<x-form-section submit="updateProfileInformation">
    <x-slot name="title">
        {{ __('Profile Information') }}
    </x-slot>

    <x-slot name="description">
        {{ __('Update your account\'s profile information and email address.') }}
    </x-slot>

    <x-slot name="form">
        @if (Laravel\Jetstream\Jetstream::managesProfilePhotos())
            <div x-data="{photoName: null, photoPreview: null}" class="col-span-6 sm:col-span-4">
                </div>
        @endif

        <div class="col-span-6 sm:col-span-4">
            <x-label for="name" value="{{ __('Name') }}" />
            <x-input id="name" type="text" class="mt-1 block w-full" wire:model="state.name" required autocomplete="name" />
            <x-input-error for="name" class="mt-2" />
        </div>

        <div class="col-span-6 sm:col-span-4">
            <x-label for="email" value="{{ __('Email') }}" />
            <x-input id="email" type="email" class="mt-1 block w-full" wire:model="state.email" required autocomplete="username" />
            <x-input-error for="email" class="mt-2" />

            </div>

        <!-- NIK & NIDN -->
        <div class="col-span-6 sm:col-span-3">
            <x-label for="nik" value="NIK" class="font-bold text-xs" />
            <x-input id="nik" type="text" class="mt-1 block w-full text-sm" wire:model="state.nik" required />
            <x-input-error for="nik" class="mt-2" />
        </div>

        <div class="col-span-6 sm:col-span-3">
            <x-label for="nidn" value="NIDN (Opsional)" class="font-bold text-xs" />
            <x-input id="nidn" type="text" class="mt-1 block w-full text-sm" wire:model="state.nidn" />
            <x-input-error for="nidn" class="mt-2" />
        </div>

        <!-- Gelar Depan & Gelar Belakang -->
        <div class="col-span-6 sm:col-span-3">
            <x-label for="gelar_depan" value="Gelar Depan (Opsional)" class="font-bold text-xs" />
            <x-input id="gelar_depan" type="text" class="mt-1 block w-full text-sm" wire:model="state.gelar_depan" />
            <x-input-error for="gelar_depan" class="mt-2" />
        </div>

        <div class="col-span-6 sm:col-span-3">
            <x-label for="gelar_belakang" value="Gelar Belakang (Opsional)" class="font-bold text-xs" />
            <x-input id="gelar_belakang" type="text" class="mt-1 block w-full text-sm" wire:model="state.gelar_belakang" />
            <x-input-error for="gelar_belakang" class="mt-2" />
        </div>

        <!-- Fakultas & Prodi -->
        <div class="col-span-6 sm:col-span-3">
            <x-label for="fakultas" value="Fakultas" class="font-bold text-xs" />
            <select id="fakultas" wire:model.live="state.fakultas" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm mt-1 block w-full text-sm">
                <option value="">-- Pilih Fakultas --</option>
                @foreach($listFakultas as $f)
                    <option value="{{ $f->nama_fakultas }}">{{ $f->nama_fakultas }}</option>
                @endforeach
            </select>
            <x-input-error for="fakultas" class="mt-2" />
        </div>

        <div class="col-span-6 sm:col-span-3">
            <x-label for="prodi" value="Program Studi" class="font-bold text-xs" />
            <select id="prodi" wire:model="state.prodi" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm mt-1 block w-full text-sm {{ empty($state['fakultas']) && auth()->user()->level != 1 ? 'bg-gray-100' : '' }}" {{ empty($state['fakultas']) && auth()->user()->level != 1 ? 'disabled' : '' }}>
                <option value="">-- {{ empty($state['fakultas']) ? 'Pilih Fakultas Dulu' : 'Pilih Prodi' }} --</option>
                @if(auth()->user()->level == 1)
                    <option value="Kosong" class="font-semibold text-indigo-600">-- Program Studi Kosong (Tanpa Prodi) --</option>
                @endif
                @foreach($listProdi as $p)
                    <option value="{{ $p->nama_prodi }}">{{ $p->nama_prodi }}</option>
                @endforeach
            </select>
            <x-input-error for="prodi" class="mt-2" />
        </div>

        <!-- Jabatan Fungsional -->
        <div class="col-span-6 sm:col-span-4">
            <x-label for="jabatan_fungsional" value="Jabatan Fungsional" class="font-bold text-xs" />
            <select id="jabatan_fungsional" wire:model="state.jabatan_fungsional" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm mt-1 block w-full text-sm">
                <option value="">-- Pilih Jabatan Fungsional --</option>
                <option value="Tenaga Pengajar">Tenaga Pengajar</option>
                <option value="Asisten Ahli">Asisten Ahli</option>
                <option value="Lektor">Lektor</option>
                <option value="Lektor Kepala">Lektor Kepala</option>
                <option value="Guru Besar">Guru Besar</option>
            </select>
            <x-input-error for="jabatan_fungsional" class="mt-2" />
        </div>

        <!-- Jabatan Struktural -->
        @if(auth()->user()->level == 1)
            <div class="col-span-6 sm:col-span-4">
                <x-label for="jabatan_struktural" value="Jabatan Struktural" class="font-bold text-xs" />
                @if($showCustomJabatan)
                    <div class="flex gap-2 mt-1">
                        <x-input id="jabatan_struktural" type="text" class="block w-full text-sm" wire:model="state.jabatan_struktural" />
                        <x-button type="button" wire:click="cancelCustomJabatan" class="bg-red-600 hover:bg-red-700 text-white font-bold">X</x-button>
                    </div>
                @else
                    <select id="jabatan_struktural" wire:model="state.jabatan_struktural" wire:change="checkJabatan" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm mt-1 block w-full text-sm">
                        <option value="">-- Tanpa Jabatan Struktural --</option>
                        <option value="Rektor">Rektor</option>
                        <option value="Dekan">Dekan</option>
                        <option value="Kaprodi">Kaprodi</option>
                        <option value="Sekprodi">Sekprodi</option>
                        <option value="Lainnya">Lainnya...</option>
                    </select>
                @endif
                <x-input-error for="jabatan_struktural" class="mt-2" />
            </div>
        @endif
    </x-slot>

    <x-slot name="actions">
        <x-action-message class="me-3" on="saved">
            {{ __('Saved.') }}
        </x-action-message>

        <x-button wire:loading.attr="disabled" wire:target="photo">
            {{ __('Save') }}
        </x-button>
    </x-slot>
</x-form-section>