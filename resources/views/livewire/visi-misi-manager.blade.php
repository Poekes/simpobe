<div class="p-6">
    <div class="flex flex-col md:flex-row justify-between items-center mb-6 gap-4">
        <h3 class="text-lg font-bold text-gray-800 uppercase">Manajemen Visi & Misi</h3>
        
        <div class="flex items-center gap-4">
            <div class="relative">
                <input wire:model.live.debounce.300ms="search" type="text" class="border-gray-300 rounded-lg text-sm w-64 pl-10" placeholder="Cari Visi atau Misi...">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
                </div>
            </div>
            
            <button wire:click="$set('confirmingVisiMisiAddition', true)" class="bg-slate-800 hover:bg-slate-900 text-white font-bold py-2 px-4 rounded-md shadow-sm uppercase text-xs tracking-widest transition">
                Tambah Visi Misi
            </button>
        </div>
    </div>

    @if (session()->has('message'))
        <div class="mb-4 bg-emerald-50 border-l-4 border-emerald-500 p-4 text-emerald-800 text-sm italic rounded shadow-sm">
            {{ session('message') }}
        </div>
    @endif
    @if (session()->has('error'))
        <div class="mb-4 bg-rose-50 border-l-4 border-rose-500 p-4 text-rose-800 text-sm italic rounded shadow-sm">
            {{ session('error') }}
        </div>
    @endif

    <div class="overflow-hidden border border-gray-200 rounded-lg shadow-sm">
        <table class="w-full divide-y divide-gray-200 text-sm text-left bg-white">
            <thead class="bg-gray-50 text-gray-500 uppercase font-bold text-[11px] tracking-wider">
                <tr>
                    <th class="px-4 py-3 w-12 text-center">No</th>
                    <th class="px-6 py-3 w-32">Tipe</th>
                    <th class="px-6 py-3">Entitas</th>
                    <th class="px-6 py-3">Visi</th>
                    <th class="px-6 py-3">Misi</th>
                    <th class="px-6 py-3 text-center w-24">Aksi</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-200 text-xs">
                @forelse ($visiMisis as $index => $vm)
                <tr class="hover:bg-gray-50 transition">
                    <td class="px-4 py-4 text-center text-gray-400">
                        {{ $visiMisis->firstItem() + $index }}
                    </td>
                    <td class="px-6 py-4">
                        @if($vm->tipe === 'Universitas')
                            <span class="px-2 py-1 bg-fuchsia-100 text-fuchsia-700 rounded-full font-bold text-[10px]">UNIVERSITAS</span>
                        @elseif($vm->tipe === 'Fakultas')
                            <span class="px-2 py-1 bg-violet-100 text-violet-700 rounded-full font-bold text-[10px]">FAKULTAS</span>
                        @else
                            <span class="px-2 py-1 bg-indigo-100 text-indigo-700 rounded-full font-bold text-[10px]">PRODI</span>
                        @endif
                    </td>
                    <td class="px-6 py-4">
                        <div class="font-bold text-slate-700 uppercase italic">
                            @if($vm->tipe === 'Universitas')
                                SELURUH UNIVERSITAS
                            @elseif($vm->tipe === 'Fakultas')
                                {{ $vm->fakultas->nama_fakultas ?? 'N/A' }}
                            @else
                                {{ $vm->prodi->nama_prodi ?? 'N/A' }}
                            @endif
                        </div>
                        @if($vm->tipe === 'Prodi' && $vm->fakultas)
                            <div class="text-[10px] text-slate-400 font-semibold mt-1 uppercase">{{ $vm->fakultas->nama_fakultas }}</div>
                        @endif
                    </td>
                    <td class="px-6 py-4 text-gray-600 leading-relaxed italic max-w-xs">
                        {{ Str::limit($vm->visi, 150) }}
                    </td>
                    <td class="px-6 py-4 text-gray-600 leading-relaxed max-w-sm">
                        <div class="prose prose-sm prose-slate max-w-none">
                            {!! Str::limit($vm->misi, 300) !!}
                        </div>
                    </td>
                    <td class="px-6 py-4 text-center">
                        <div class="flex justify-center space-x-2">
                            <button wire:click="editVisiMisi({{ $vm->id }})" class="text-blue-600 hover:text-blue-800 transition" title="Edit">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                                </svg>
                            </button>
                            <button wire:click="confirmVisiMisiDeletion({{ $vm->id }})" class="text-red-600 hover:text-red-800 transition" title="Hapus">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                                </svg>
                            </button>
                        </div>
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="6" class="px-6 py-12 text-center text-gray-400 italic">Data Visi Misi belum tersedia.</td>
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <div class="mt-6">
        {{ $visiMisis->links() }}
    </div>

    <!-- Modal Form -->
    <x-dialog-modal wire:model="confirmingVisiMisiAddition">
        <x-slot name="title">
            <div class="text-slate-800 uppercase italic font-black">
                {{ $selectedId ? 'Edit Visi Misi' : 'Tambah Visi Misi Baru' }}
            </div>
        </x-slot>

        <x-slot name="content">
            <div class="space-y-6">
                <!-- Tipe Selection -->
                <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
                    @foreach(['Universitas', 'Fakultas', 'Prodi'] as $t)
                        <label class="cursor-pointer">
                            <input type="radio" wire:model.live="tipe" value="{{ $t }}" class="sr-only peer">
                            <div class="p-3 rounded-lg border-2 border-slate-100 peer-checked:border-indigo-500 peer-checked:bg-indigo-50 transition-all text-center">
                                <div class="text-[10px] font-black uppercase tracking-widest text-slate-400 peer-checked:text-indigo-600">{{ $t }}</div>
                            </div>
                        </label>
                    @endforeach
                </div>

                @if($tipe !== 'Universitas')
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div class="space-y-1.5">
                            <x-label value="Pilih Fakultas" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                            <select wire:model.live="fakultas_id" class="w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-sm">
                                <option value="">-- Pilih Fakultas --</option>
                                @foreach($listFakultas as $f)
                                    <option value="{{ $f->id }}">{{ $f->nama_fakultas }}</option>
                                @endforeach
                            </select>
                            <x-input-error for="fakultas_id" />
                        </div>
                        
                        @if($tipe === 'Prodi')
                        <div class="space-y-1.5">
                            <x-label value="Pilih Program Studi" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                            <select wire:model="prodi_id" class="w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-sm">
                                <option value="">-- Pilih Prodi --</option>
                                @foreach($listProdi as $p)
                                    <option value="{{ $p->id }}">{{ $p->nama_prodi }}</option>
                                @endforeach
                            </select>
                            <x-input-error for="prodi_id" />
                        </div>
                        @endif
                    </div>
                @endif

                <div class="space-y-1.5">
                    <x-label value="Visi" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                    <textarea wire:model.defer="visi" class="w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-sm italic p-3" rows="3" placeholder="Masukkan visi..."></textarea>
                    <x-input-error for="visi" />
                </div>

                <div class="space-y-1.5">
                    <x-label value="Misi" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                    <div wire:ignore>
                        <textarea id="misi-editor" wire:model.defer="misi" class="ckeditor-5 w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-sm p-3" rows="5" placeholder="Masukkan misi..."></textarea>
                    </div>
                    <x-input-error for="misi" />
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div class="space-y-1.5">
                        <x-label value="Tujuan (Opsional)" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                        <div wire:ignore>
                            <textarea id="tujuan-editor" wire:model.defer="tujuan" class="ckeditor-5 w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-[10px] p-3" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="space-y-1.5">
                        <x-label value="Sasaran (Opsional)" class="text-[10px] font-bold uppercase tracking-wider text-slate-500" />
                        <div wire:ignore>
                            <textarea id="sasaran-editor" wire:model.defer="sasaran" class="ckeditor-5 w-full rounded-lg border-slate-200 focus:ring-indigo-500 focus:border-indigo-500 text-[10px] p-3" rows="3"></textarea>
                        </div>
                    </div>
                </div>
            </div>
        </x-slot>

        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingVisiMisiAddition', false)">Batal</x-secondary-button>
            <x-button class="ml-2 bg-slate-800" wire:click="saveVisiMisi">Simpan Data</x-button>
        </x-slot>
    </x-dialog-modal>

    <!-- Modal Hapus -->
    <x-confirmation-modal wire:model="confirmingVisiMisiDeletion">
        <x-slot name="title">Hapus Visi Misi</x-slot>
        <x-slot name="content">Apakah Anda yakin ingin menghapus data Visi Misi ini?</x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingVisiMisiDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ms-3" wire:click="deleteVisiMisi">Hapus Sekarang</x-danger-button>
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

    <script src="https://cdn.ckeditor.com/ckeditor5/41.1.0/classic/ckeditor.js"></script>
    <script>
        document.addEventListener('livewire:initialized', () => {
            const editors = new Map();

            async function initEditors() {
                const elements = document.querySelectorAll('.ckeditor-5');
                for (const el of elements) {
                    if (editors.has(el.id) || el.dataset.ckeditorInitialized === 'true') {
                        if (editors.has(el.id)) {
                            const editor = editors.get(el.id);
                            if (editor.getData() !== el.value) {
                                editor.setData(el.value || '');
                            }
                        }
                        continue;
                    }

                    el.dataset.ckeditorInitialized = 'true';

                    try {
                        const editor = await ClassicEditor.create(el, {
                            toolbar: ['heading', '|', 'bold', 'italic', 'link', 'bulletedList', 'numberedList', 'blockQuote', 'insertTable', 'undo', 'redo']
                        });
                        
                        editors.set(el.id, editor);
                        editor.setData(el.value || '');

                        editor.model.document.on('change:data', () => {
                            let data = editor.getData();
                            let model = el.getAttribute('wire:model') || el.getAttribute('wire:model.defer');
                            if (model) {
                                @this.set(model, data);
                            }
                        });
                    } catch (error) {
                        console.error(error);
                        el.dataset.ckeditorInitialized = 'false';
                    }
                }
            }

            initEditors();

            Livewire.hook('morph.updated', (el, component) => {
                initEditors();
            });

            window.addEventListener('visi-misi-modal-opened', () => {
                setTimeout(initEditors, 200);
            });
        });
    </script>
</div>
