<div>
    <script src="https://cdn.ckeditor.com/ckeditor5/41.1.0/classic/ckeditor.js" data-navigate-once></script>
    @if (session()->has('message'))
        <div class="mb-4 p-2 bg-green-100 border border-green-400 text-green-700 rounded text-xs shadow-sm">
            {{ session('message') }}
        </div>
    @endif
    @if (session()->has('error'))
        <div class="mb-4 p-2 bg-red-100 border border-red-400 text-red-700 rounded text-xs shadow-sm">
            {{ session('error') }}
        </div>
    @endif

    <div class="flex flex-col md:flex-row justify-between items-center mb-6 gap-4">
        <div>
            <h3 class="text-lg font-semibold text-gray-800">Data Sub-CPMK</h3>
            <p class="text-[10px] text-gray-500 uppercase tracking-widest font-medium">Prodi: {{ $prodi }} | Detail Capaian Pembelajaran Mata Kuliah</p>
        </div>

        <div class="flex flex-wrap items-center gap-2 w-full md:w-auto justify-end">
            <div class="relative w-full md:w-64">
                <input wire:model.live.debounce.300ms="search" type="text" placeholder="Cari Sub-CPMK / Materi..." 
                    class="w-full text-xs border-gray-300 focus:ring-blue-500 rounded-md shadow-sm">
            </div>

            @if(Auth::user()->isKaprodiOrSetara())
                <x-secondary-button wire:click="showImportModal" class="h-9">Import</x-secondary-button>
                <x-button wire:click="showModal" class="h-9 bg-indigo-600 hover:bg-indigo-700"> Tambah Sub-CPMK </x-button>
            @endif
        </div>
    </div>

    @include('livewire.partials._kurikulum-selector')

    <div class="overflow-hidden shadow-md sm:rounded-lg border border-gray-200">
        <table class="w-full text-left border-collapse bg-white">
            <thead>
                <tr class="bg-gray-100 text-gray-700 uppercase text-[11px] font-bold tracking-wider border-b">
                    @if(Auth::user()->isKaprodiOrSetara())
                        <th class="p-3 border text-center w-10">
                            <input type="checkbox" wire:model.live="selectAll" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                        </th>
                    @endif
                    <th class="p-3 border text-center w-12">No</th>
                    <th class="p-3 border w-1/3">CPMK (Referensi Induk)</th>
                    <th class="p-3 border w-44">Kode Sub-CPMK</th>
                    <th class="p-3 border">Uraian Sub-CPMK</th>
                    <th class="p-3 border w-1/4">Materi Pembelajaran</th>
                    <th class="p-3 border text-center w-24">Aksi</th>
                </tr>
            </thead>
            <tbody class="text-sm text-gray-700">
                @php
                    $all_cpmks = \App\Models\Cpmk::where('kurikulum_id', $kurikulumId)
                        ->when(empty($prodi) || $prodi === 'Kosong', function($q) {
                            $q->whereNull('prodi')->orWhere('prodi', '')->orWhere('prodi', 'Kosong');
                        }, function($q) use ($prodi) {
                            $q->where('prodi', $prodi);
                        })
                        ->get()
                        ->keyBy('kode_cpmk');

                    $cpmk_codes = $all_cpmks->keys()->sort(function($a, $b) {
                        return strlen($b) <=> strlen($a);
                    })->values()->toArray();

                    $groups = $sub_cpmks->groupBy(function($item) use ($cpmk_codes) {
                        $subCode = trim($item->kode_sub_cpmk);
                        $clean = preg_replace('/^sub-/i', '', $subCode);

                        foreach ($cpmk_codes as $cCode) {
                            if (str_starts_with($clean, $cCode)) {
                                return $cCode;
                            }
                        }

                        if (strlen($subCode) === 13 && str_starts_with(strtoupper($subCode), 'SUB-CPMK')) {
                            return 'CPMK' . substr($subCode, 8, 3);
                        }

                        if (strlen($subCode) === 12 && str_starts_with(strtoupper($subCode), 'SUB-CPMK')) {
                            return 'CPMK' . substr($subCode, 8, 3);
                        }

                        if (strlen($subCode) === 14 && str_starts_with(strtoupper($subCode), 'SUB-CPMK')) {
                            return 'CPMK' . substr($subCode, 8, 4);
                        }

                        $len = strlen($clean);
                        if ($len >= 9) {
                            return substr($clean, 0, 8);
                        }
                        return substr($clean, 0, 7);
                    });
                    $mainNo = 1;
                @endphp

                @forelse($groups as $cpmk_code => $items)
                    @php
                        $cpmk_data = $all_cpmks->get($cpmk_code)
                            ?? \App\Models\Cpmk::where('kode_cpmk', $cpmk_code)
                                ->where('kurikulum_id', $kurikulumId)
                                ->when(empty($prodi) || $prodi === 'Kosong', function($q) {
                                    $q->whereNull('prodi')->orWhere('prodi', '')->orWhere('prodi', 'Kosong');
                                }, function($q) use ($prodi) {
                                    $q->where('prodi', $prodi);
                                })
                                ->first();
                        $rowCount = count($items);
                    @endphp
                    
                    @foreach($items as $index => $sub)
                    <tr class="hover:bg-gray-50 border-b align-top transition-colors">
                        @if(Auth::user()->isKaprodiOrSetara())
                            <td class="p-3 border text-center align-top">
                                <input type="checkbox" wire:model.live="selectedIds" value="{{ $sub->id }}" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                            </td>
                        @endif
                        @if($index === 0)
                        <td class="p-3 border text-center font-bold bg-gray-50/50" rowspan="{{ $rowCount }}">
                            {{ $mainNo++ }}
                        </td>
                        <td class="p-3 border bg-blue-50/10" rowspan="{{ $rowCount }}">
                            @if($cpmk_data)
                                <div class="flex flex-col">
                                    <span class="text-xs font-bold text-blue-700 mb-1">{{ $cpmk_data->kode_cpmk }}</span>
                                    <span class="text-[11px] leading-relaxed text-gray-600 italic">{{ $cpmk_data->deskripsi_cpmk }}</span>
                                </div>
                            @else
                                <div class="flex flex-col">
                                    <span class="text-red-500 font-bold text-[10px]">CPMK TIDAK DITEMUKAN</span>
                                    <span class="text-[9px] text-gray-400 italic">Kode "{{ $cpmk_code }}" prodi {{ $prodi }}</span>
                                </div>
                            @endif
                        </td>
                        @endif

                        <td class="p-3 border font-mono">
                            <span class="text-indigo-700 font-bold bg-indigo-50 px-2 py-1 rounded border border-indigo-100 shadow-sm block text-center text-[11px]">
                                {{ $sub->kode_sub_cpmk }}
                            </span>
                        </td>

                        <td class="p-3 border leading-relaxed text-gray-800 text-xs">
                            {{ $sub->uraian_sub_cpmk }}
                        </td>
                        
                        <td class="p-3 border text-gray-600 text-[11px] leading-relaxed ck-content">
                            {!! $sub->materi_pembelajaran !!}
                        </td>
                        
                        <td class="p-3 border text-center whitespace-nowrap">
                            <div class="flex justify-center gap-1">
                                <button wire:click="edit({{ $sub->id }})" class="text-blue-600 hover:text-blue-800 p-1">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path></svg>
                                </button>
                                @if(Auth::user()->isKaprodiOrSetara())
                                    <button wire:click="confirmDelete({{ $sub->id }})" class="text-red-600 hover:text-red-800 p-1">
                                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                    </button>
                                @endif
                            </div>
                        </td>
                    </tr>
                    @endforeach
                @empty
                    <tr>
                        <td colspan="{{ Auth::user()->isKaprodiOrSetara() ? 7 : 6 }}" class="p-10 text-center text-gray-500 italic border">Data Sub-CPMK tidak ditemukan.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    {{-- MODAL IMPORT --}}
    <x-dialog-modal wire:model="confirmingImport">
        <x-slot name="title">Import Sub-CPMK</x-slot>
        <x-slot name="content">
            <div class="mb-4">
                <x-secondary-button wire:click="downloadTemplate" class="text-xs">Download Template</x-secondary-button>
            </div>
            <div class="mt-4">
                <x-label value="File Excel" />
                <x-file-upload id="file_import" wire:model="file_import" />
                <x-input-error for="file_import" class="mt-2" />
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingImport', false)">Batal</x-secondary-button>
            <x-button class="ml-2 bg-indigo-600" wire:click="importProses">Proses Import</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- MODAL TAMBAH/EDIT --}}
    <x-dialog-modal wire:model="confirmingItemAddEdit">
        <x-slot name="title">{{ $selected_id ? 'Edit Sub-CPMK' : 'Tambah Sub-CPMK' }}</x-slot>
        <x-slot name="content">
            <div class="grid grid-cols-1 gap-4">
                <div>
                    <x-label for="kode_sub_cpmk" value="Kode Sub-CPMK (Contoh: Sub-CPMK0111)" />
                    <x-input id="kode_sub_cpmk" type="text" class="mt-1 block w-full text-sm font-mono {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" wire:model.defer="kode_sub_cpmk" placeholder="Sub-CPMK0111" :disabled="!Auth::user()->isKaprodiOrSetara()" />
                    <x-input-error for="kode_sub_cpmk" class="mt-2" />
                </div>
                <div>
                    <x-label for="uraian_sub_cpmk" value="Uraian Sub-CPMK" />
                    <textarea class="mt-1 block w-full border-gray-300 rounded-md shadow-sm text-sm {{ Auth::user()->isKaprodiOrSetara() ? 'bg-white' : 'bg-gray-50 cursor-not-allowed' }}" rows="3" wire:model.defer="uraian_sub_cpmk" @disabled(!Auth::user()->isKaprodiOrSetara())></textarea>
                    <x-input-error for="uraian_sub_cpmk" class="mt-2" />
                </div>
                <div>
                    <x-label for="materi_pembelajaran_editor" value="Materi Pembelajaran" />
                    <div wire:ignore
                         x-data="{ value: @entangle('materi_pembelajaran') }"
                         x-init="
                             const initEditor = () => {
                                 if (typeof ClassicEditor === 'undefined') {
                                     setTimeout(initEditor, 100);
                                     return;
                                 }
                                 if ($refs.editorMateri._ckeditor) {
                                     return;
                                 }
                                 ClassicEditor.create($refs.editorMateri, {
                                     toolbar: ['heading', '|', 'bold', 'italic', 'link', 'bulletedList', 'numberedList', 'blockQuote', 'insertTable', 'undo', 'redo']
                                 }).then(editor => {
                                     $refs.editorMateri._ckeditor = editor;
                                     editor.setData(value || '');
                                     editor.model.document.on('change:data', () => {
                                         value = editor.getData();
                                     });
                                     $watch('value', val => {
                                         if (editor.getData() !== (val || '')) {
                                             editor.setData(val || '');
                                         }
                                     });
                                 }).catch(error => {
                                     console.error('CKEditor Error:', error);
                                 });
                             };
                             initEditor();
                         ">
                        <textarea x-ref="editorMateri" id="materi_pembelajaran_editor" class="mt-1 block w-full border-gray-300 rounded-md shadow-sm text-sm" rows="3"></textarea>
                    </div>
                    <x-input-error for="materi_pembelajaran" class="mt-2" />
                </div>
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemAddEdit', false)">Batal</x-secondary-button>
            <x-button class="ml-2 bg-indigo-600" wire:click="save">Simpan</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- MODAL HAPUS --}}
    <x-confirmation-modal wire:model="confirmingItemDeletion">
        <x-slot name="title">Hapus Sub-CPMK</x-slot>
        <x-slot name="content">Apakah Anda yakin ingin menghapus data ini?</x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="delete">Hapus</x-danger-button>
        </x-slot>
    </x-confirmation-modal>

    <style>
        .ck-editor__editable {
            min-height: 150px;
        }
        .ck-content {
            font-size: 0.875rem;
            line-height: 1.25rem;
        }
    </style>
</div>