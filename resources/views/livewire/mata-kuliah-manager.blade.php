<div>
    {{-- Notifikasi --}}
    @if (session()->has('message'))
        <div class="mb-4 bg-green-100 border-l-4 border-green-500 text-green-700 p-3 text-sm rounded shadow-sm">{{ session('message') }}</div>
    @endif
    @if (session()->has('error'))
        <div class="mb-4 bg-red-100 border-l-4 border-red-500 text-red-700 p-3 text-sm rounded shadow-sm">{{ session('error') }}</div>
    @endif

    <div class="flex flex-col md:flex-row justify-between items-center mb-6 gap-4">
        <div>
            <h3 class="text-lg font-semibold text-gray-800">Daftar Mata Kuliah</h3>
            <p class="text-xs text-gray-500">Program Studi: <span class="font-bold text-indigo-600">{{ $prodi }}</span></p>
        </div>

        <div class="flex flex-wrap w-full md:w-auto gap-3 justify-end items-center">
            <div class="relative flex-grow max-w-xs">
                <span class="absolute inset-y-0 left-0 pl-3 flex items-center text-gray-400">
                    <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/></svg>
                </span>
                <input type="text" wire:model.live.debounce.300ms="search" placeholder="Cari Kode atau Nama MK..." class="pl-10 block w-full text-sm border-gray-300 rounded-md focus:ring-indigo-500 focus:border-indigo-500">
            </div>

            @if(Auth::user()->isKaprodiOrSetara())
                <x-secondary-button wire:click="showImportModal" class="h-10">IMPORT</x-secondary-button>
                <button wire:click="showModal" class="bg-slate-800 hover:bg-slate-900 text-white font-bold py-2 px-4 rounded-md shadow-sm uppercase text-xs tracking-widest transition h-10">
                    Tambah MK
                </button>
            @endif
        </div>
    </div>

    @include('livewire.partials._kurikulum-selector')

    <div class="overflow-x-auto shadow-md sm:rounded-lg border border-gray-100">
        <table class="w-full text-left border-collapse bg-white">
            <thead>
                <tr class="bg-gray-100 text-[11px] uppercase text-gray-700 border-b">
                    @if(Auth::user()->isKaprodiOrSetara())
                        <th class="p-3 border text-center w-10">
                            <input type="checkbox" wire:model.live="selectAll" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                        </th>
                    @endif
                    <th class="p-3 border text-center w-12">No</th>
                    <th class="p-3 border w-32 font-bold">Kode MK</th>
                    <th class="p-3 border">Nama Mata Kuliah</th>
                    <th class="p-3 border text-center w-24">Jenis</th>
                    <th class="p-3 border">Deskripsi</th>
                    <th class="p-3 border text-center">SKS</th>
                    <th class="p-3 border text-center">Teori</th>
                    <th class="p-3 border text-center">Praktik</th>
                    <th class="p-3 border text-center">Smt</th>
                    <th class="p-3 border text-center w-24">Aksi</th>
                </tr>
            </thead>
            <tbody class="text-xs">
                @php
                    $groupedBySmt = $mata_kuliahs->groupBy('smt');
                @endphp
                @forelse($groupedBySmt as $smt => $mks)
                    {{-- Baris Header Semester --}}
                    <tr class="bg-indigo-50/30 font-extrabold text-[11px] text-indigo-950 border-b">
                        <td colspan="{{ Auth::user()->isKaprodiOrSetara() ? 11 : 10 }}" class="p-3 border text-left uppercase tracking-wider">
                            Semester {{ $smt }}
                        </td>
                    </tr>
                    @foreach($mks as $mk)
                        <tr class="hover:bg-gray-50 border-b transition">
                            @if(Auth::user()->isKaprodiOrSetara())
                                <td class="p-3 border text-center">
                                    <input type="checkbox" wire:model.live="selectedIds" value="{{ $mk->id }}" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                                </td>
                            @endif
                            <td class="p-3 border text-center text-gray-500">{{ $loop->iteration }}</td>
                            <td class="p-3 border font-bold text-slate-700 font-mono">{{ $mk->kode_mk }}</td>
                            <td class="p-3 border font-medium text-gray-800">{{ $mk->nama_mk }}</td>
                            <td class="p-3 border text-center">
                                @if(Auth::user()->isKaprodiOrSetara())
                                    <button wire:click="togglePilihan({{ $mk->id }})" class="focus:outline-none" title="Klik untuk mengubah jenis mata kuliah">
                                        @if($mk->is_pilihan)
                                            <span class="px-2 py-1 bg-amber-100 text-amber-800 border border-amber-200 rounded text-[10px] font-extrabold shadow-sm hover:bg-amber-200 transition">Pilihan</span>
                                        @else
                                            <span class="px-2 py-1 bg-slate-100 text-slate-600 border border-slate-200 rounded text-[10px] font-bold shadow-sm hover:bg-slate-200 transition">Wajib</span>
                                        @endif
                                    </button>
                                @else
                                    @if($mk->is_pilihan)
                                        <span class="px-2 py-1 bg-amber-100 text-amber-800 border border-amber-200 rounded text-[10px] font-extrabold shadow-sm">Pilihan</span>
                                    @else
                                        <span class="px-2 py-1 bg-slate-100 text-slate-600 border border-slate-200 rounded text-[10px] font-bold shadow-sm">Wajib</span>
                                    @endif
                                @endif
                            </td>
                            <td class="p-3 border text-gray-600 max-w-xs truncate" title="{{ $mk->deskripsi }}">{{ $mk->deskripsi ?? '-' }}</td>
                            <td class="p-3 border text-center font-bold text-indigo-700">{{ $mk->sks }}</td>
                            <td class="p-3 border text-center text-gray-600">{{ $mk->sks_teori }}</td>
                            <td class="p-3 border text-center text-gray-600">{{ $mk->sks_praktik }}</td>
                            <td class="p-3 border text-center">
                                <span class="px-2 py-1 bg-gray-100 text-gray-700 rounded text-[10px] font-bold border border-gray-200">{{ $mk->smt }}</span>
                            </td>
                            <td class="p-3 border text-center">
                                <div class="flex justify-center space-x-1">
                                    <button wire:click="edit({{ $mk->id }})" class="text-blue-600 hover:text-blue-800 p-1 hover:bg-blue-50 rounded transition">
                                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path></svg>
                                    </button>
                                    @if(Auth::user()->isKaprodiOrSetara())
                                        <button wire:click="confirmDelete({{ $mk->id }})" class="text-red-600 hover:text-red-800 p-1 hover:bg-red-50 rounded transition">
                                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                        </button>
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @endforeach
                    {{-- Baris Total SKS Per Semester --}}
                    <tr class="bg-indigo-50/50 font-bold border-b text-indigo-950">
                        <td colspan="{{ Auth::user()->isKaprodiOrSetara() ? 6 : 5 }}" class="p-3 border text-right">
                            Total SKS Semester {{ $smt }} :
                        </td>
                        <td class="p-3 border text-center font-extrabold text-indigo-700 bg-indigo-50/80">
                            {{ $mks->sum('sks') }}
                        </td>
                        <td class="p-3 border text-center text-indigo-900 font-bold bg-indigo-50/40">
                            {{ $mks->sum('sks_teori') }}
                        </td>
                        <td class="p-3 border text-center text-indigo-900 font-bold bg-indigo-50/40">
                            {{ $mks->sum('sks_praktik') }}
                        </td>
                        <td colspan="2" class="p-3 border"></td>
                    </tr>
                @empty
                    <tr><td colspan="{{ Auth::user()->isKaprodiOrSetara() ? 11 : 10 }}" class="p-8 text-center text-gray-500 italic bg-white">Tidak ada data mata kuliah.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>

    {{-- MODAL IMPORT --}}
    <x-dialog-modal wire:model.live="confirmingImport">
        <x-slot name="title">Import Mata Kuliah</x-slot>
        <x-slot name="content">
            <div class="mb-4">
                <x-secondary-button wire:click="downloadTemplate" class="text-xs">Download Template</x-secondary-button>
                <p class="mt-2 text-[10px] text-gray-500 italic">*Format: ID, Kode MK, Nama MK, Deskripsi, SKS, Teori, Praktik, Smt, Prodi.</p>
            </div>
            <div class="mt-4">
                <x-label value="Upload File Excel" />
                <x-file-upload id="file_import" wire:model="file_import" />
                <x-input-error for="file_import" class="mt-2" />
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingImport', false)">Batal</x-secondary-button>
            <x-button class="ml-2" wire:click="importProses">Import</x-button>
        </x-slot>
    </x-dialog-modal>

        {{-- MODAL TAMBAH/EDIT --}}
    <x-dialog-modal wire:model.live="confirmingItemAddEdit">
        <x-slot name="title">{{ $selected_id ? 'Edit Mata Kuliah' : 'Tambah Mata Kuliah' }}</x-slot>
        <x-slot name="content">
            <div class="grid grid-cols-2 gap-4 mt-2">
                <div class="col-span-2 sm:col-span-1">
                    <x-label for="kode_mk" value="Kode MK" />
                    <x-input id="kode_mk" type="text" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="kode_mk" placeholder="Contoh: MK001" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    <x-input-error for="kode_mk" class="mt-1" />
                </div>
                <div class="col-span-2 sm:col-span-1">
                    <x-label for="smt" value="Semester (1-8)" />
                    <x-input id="smt" type="number" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="smt" min="1" max="8" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    <x-input-error for="smt" class="mt-1" />
                </div>
                <div class="col-span-2">
                    <x-label for="nama_mk" value="Nama Mata Kuliah" />
                    <x-input id="nama_mk" type="text" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="nama_mk" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    <x-input-error for="nama_mk" class="mt-1" />
                </div>
                <div class="col-span-2">
                    <x-label for="deskripsi" value="Deskripsi Mata Kuliah" />
                    <textarea id="deskripsi" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm focus:ring-indigo-500 focus:border-indigo-500 text-sm" wire:model.defer="deskripsi" rows="3"></textarea>
                    <x-input-error for="deskripsi" class="mt-1" />
                </div>
                <div class="col-span-2 sm:col-span-1">
                    <x-label for="sks" value="Total SKS" />
                    <x-input id="sks" type="number" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="sks" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    <x-input-error for="sks" class="mt-1" />
                </div>
                <div class="col-span-2 sm:col-span-1 grid grid-cols-2 gap-2">
                    <div>
                        <x-label for="sks_teori" value="Teori" />
                        <x-input id="sks_teori" type="number" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="sks_teori" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    </div>
                    <div>
                        <x-label for="sks_praktik" value="Praktik" />
                        <x-input id="sks_praktik" type="number" class="mt-1 block w-full {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="sks_praktik" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    </div>
                </div>
                @if(Auth::user()->isKaprodiOrSetara())
                    <div class="col-span-2">
                        <label class="inline-flex items-center cursor-pointer mt-2">
                            <input type="checkbox" wire:model.defer="is_pilihan" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                            <span class="ml-2 text-sm font-semibold text-gray-700">Mata Kuliah Pilihan (Elective)</span>
                        </label>
                        <x-input-error for="is_pilihan" class="mt-1" />
                    </div>
                @endif
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemAddEdit', false)">Batal</x-secondary-button>
            <x-button class="ml-2 bg-slate-800" wire:click="save">Simpan MK</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- MODAL KONFIRMASI HAPUS --}}
    <x-confirmation-modal wire:model.live="confirmingItemDeletion">
        <x-slot name="title">Hapus Mata Kuliah</x-slot>
        <x-slot name="content">Apakah Anda yakin ingin menghapus mata kuliah ini? Tindakan ini tidak dapat dibatalkan.</x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="delete">Ya, Hapus</x-danger-button>
        </x-slot>
    </x-confirmation-modal>
    
</div>