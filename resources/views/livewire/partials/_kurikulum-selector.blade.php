<div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-5 bg-slate-50 p-4 rounded-lg border border-slate-100">
    <div class="flex items-center gap-3">
        <label for="filter_kurikulum_id" class="text-sm font-semibold text-slate-700">Kurikulum OBE:</label>
        <select id="filter_kurikulum_id" wire:model.live="kurikulumId" class="text-sm border-gray-300 rounded-md shadow-sm focus:ring-slate-500 focus:border-slate-500 bg-white min-w-[200px]">
            @forelse($this->getKurikulumList() as $k)
                <option value="{{ $k->id }}">{{ $k->nama_kurikulum }}@if($k->prodi) — {{ $k->prodi->nama_prodi }}@endif ({{ $k->tahun }}) {{$k->is_aktif ? '— Aktif' : ''}}</option>
            @empty
                <option value="">— Belum ada kurikulum —</option>
            @endforelse
        </select>
    </div>

    @if(auth()->user()->isKaprodiOrSetara() && count($selectedIds) > 0)
        <x-danger-button wire:click="confirmBulkDeletion" class="h-10">
            Hapus Terpilih ({{ count($selectedIds) }})
        </x-danger-button>
    @endif

    {{-- Confirmation Modal for Bulk Deletion --}}
    <x-confirmation-modal wire:model="confirmingBulkDeletion">
        <x-slot name="title">Hapus Data Terpilih</x-slot>
        <x-slot name="content">
            <p class="text-sm text-gray-700">Apakah Anda yakin ingin menghapus <strong>{{ count($selectedIds) }}</strong> data terpilih? Tindakan ini tidak dapat dibatalkan.</p>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingBulkDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="deleteSelected">Ya, Hapus</x-danger-button>
        </x-slot>
    </x-confirmation-modal>
</div>
