<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        $this->cleanupNonInformatikaDataIfPresent();

        foreach (['kurikulums', 'rps', 'visi_misi'] as $table) {
            foreach (['prodi_id', 'id_prodi'] as $column) {
                $this->dropColumnSafely($table, $column);
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (Schema::hasTable('kurikulums') && ! Schema::hasColumn('kurikulums', 'prodi_id')) {
            Schema::table('kurikulums', function (Blueprint $table): void {
                $table->foreignId('prodi_id')->nullable()->after('id')->constrained('prodi')->onDelete('cascade');
            });
        }

        if (Schema::hasTable('rps') && ! Schema::hasColumn('rps', 'prodi_id')) {
            Schema::table('rps', function (Blueprint $table): void {
                $table->foreignId('prodi_id')->nullable()->after('user_id')->constrained('prodi');
            });
        }

        if (Schema::hasTable('visi_misi') && ! Schema::hasColumn('visi_misi', 'prodi_id')) {
            Schema::table('visi_misi', function (Blueprint $table): void {
                $table->foreignId('prodi_id')->nullable()->after('fakultas_id')->constrained('prodi')->onDelete('cascade');
            });
        }
    }

    private function dropColumnSafely(string $table, string $column): void
    {
        if (! Schema::hasTable($table) || ! Schema::hasColumn($table, $column)) {
            return;
        }

        if (Schema::getConnection()->getDriverName() === 'sqlite') {
            $this->rebuildSqliteTableWithoutColumn($table, $column);

            return;
        }

        try {
            $foreignKeys = Schema::getForeignKeys($table);
            foreach ($foreignKeys as $fk) {
                if (in_array($column, $fk['columns'] ?? [], true)) {
                    Schema::table($table, function (Blueprint $blueprint) use ($fk): void {
                        $blueprint->dropForeign($fk['name']);
                    });
                }
            }
        } catch (\Throwable) {
            // Abaikan jika foreign key tidak terdaftar pada schema existing.
        }

        try {
            $indexes = Schema::getIndexes($table);
            foreach ($indexes as $index) {
                if (in_array($column, $index['columns'] ?? [], true) && ! ($index['primary'] ?? false)) {
                    Schema::table($table, function (Blueprint $blueprint) use ($index): void {
                        $blueprint->dropIndex($index['name']);
                    });
                }
            }
        } catch (\Throwable) {
            // Abaikan jika index tidak tersedia atau ikut terhapus bersama FK.
        }

        Schema::table($table, function (Blueprint $blueprint) use ($column): void {
            $blueprint->dropColumn($column);
        });
    }

    private function rebuildSqliteTableWithoutColumn(string $table, string $column): void
    {
        if ($column !== 'prodi_id') {
            return;
        }

        $tmpTable = "{$table}__tmp_no_prodi_id";
        $columnsToCopy = array_values(array_filter(
            Schema::getColumnListing($table),
            fn (string $col): bool => $col !== $column
        ));

        $fkRow = DB::selectOne('PRAGMA foreign_keys');
        $wasFkEnabled = (int) ($fkRow->foreign_keys ?? 0) === 1;

        if ($wasFkEnabled) {
            DB::statement('PRAGMA foreign_keys = OFF');
        }

        try {
            Schema::dropIfExists($tmpTable);

            if ($table === 'kurikulums') {
                Schema::create($tmpTable, function (Blueprint $blueprint): void {
                    $blueprint->id();
                    $blueprint->string('nama_kurikulum');
                    $blueprint->year('tahun');
                    $blueprint->boolean('is_aktif')->default(true);
                    $blueprint->text('deskripsi')->nullable();
                    $blueprint->timestamps();
                });
            } elseif ($table === 'rps') {
                Schema::create($tmpTable, function (Blueprint $blueprint): void {
                    $blueprint->id();
                    $blueprint->string('kode_mk');
                    $blueprint->foreignId('koordinator_id')->constrained('users');
                    $blueprint->text('deskripsi')->nullable();
                    $blueprint->json('bahan_kajian')->nullable();
                    $blueprint->json('pustaka')->nullable();
                    $blueprint->boolean('integrasi_penelitian')->default(false);
                    $blueprint->boolean('integrasi_pkm')->default(false);
                    $blueprint->string('prasyarat_kode_mk')->nullable();
                    $blueprint->foreignId('user_id')->nullable()->constrained('users');
                    $blueprint->string('tahun_ajaran')->nullable();
                    $blueprint->boolean('konfirmasi_kaprodi')->default(false);
                    $blueprint->string('status_konfirmasi')->default('Pending');
                    $blueprint->text('catatan_revisi')->nullable();
                    $blueprint->boolean('distribusi_scalsa')->default(false);
                    $blueprint->json('jadwal_settings')->nullable();
                    $blueprint->timestamps();
                });
            } elseif ($table === 'visi_misi') {
                Schema::create($tmpTable, function (Blueprint $blueprint): void {
                    $blueprint->id();
                    $blueprint->enum('tipe', ['Universitas', 'Fakultas', 'Prodi']);
                    $blueprint->foreignId('fakultas_id')->nullable()->constrained('fakultas')->onDelete('cascade');
                    $blueprint->text('visi');
                    $blueprint->text('misi');
                    $blueprint->text('tujuan')->nullable();
                    $blueprint->text('sasaran')->nullable();
                    $blueprint->timestamps();
                });
            } else {
                return;
            }

            $targetCols = array_values(array_intersect($columnsToCopy, Schema::getColumnListing($tmpTable)));
            if (! empty($targetCols)) {
                $colList = implode(', ', array_map(fn (string $c): string => "\"{$c}\"", $targetCols));
                DB::statement("INSERT INTO \"{$tmpTable}\" ({$colList}) SELECT {$colList} FROM \"{$table}\"");
            }

            Schema::drop($table);
            Schema::rename($tmpTable, $table);
        } finally {
            if ($wasFkEnabled) {
                DB::statement('PRAGMA foreign_keys = ON');
            }
        }
    }

    private function cleanupNonInformatikaDataIfPresent(): void
    {
        if (! Schema::hasTable('prodi') || ! Schema::hasTable('kurikulums')) {
            return;
        }

        $hasOtherProdis = DB::table('prodi')
            ->where('nama_prodi', '!=', 'S1 Informatika')
            ->exists();

        if (! $hasOtherProdis) {
            return;
        }

        $informatikaProdi = DB::table('prodi')
            ->where('nama_prodi', 'S1 Informatika')
            ->orWhere('kode_prodi', 'INF-S1')
            ->first();

        $informatikaKurikulumIds = collect();
        if (Schema::hasColumn('kurikulums', 'prodi_id') && $informatikaProdi) {
            $informatikaKurikulumIds = DB::table('kurikulums')
                ->where('prodi_id', $informatikaProdi->id)
                ->pluck('id');
        }

        if ($informatikaKurikulumIds->isEmpty()) {
            $informatikaKurikulumIds = DB::table('kurikulums')
                ->where('nama_kurikulum', 'like', '%Informatika%')
                ->pluck('id');
        }

        $keepKurikulumIds = $informatikaKurikulumIds->all();

        $obeTables = [
            'relasi_capaian',
            'metode_penilaian',
            'pemetaan_mk_cpl_cpmk',
            'cpl_bk_mk',
            'cpl_cpmk',
            'cpl_mk',
            'bk_mk',
            'cpl_bk',
            'cpl_pl',
            'organisasi_mk',
            'sub_cpmk',
            'cpmk',
            'bahan_kajian',
            'profil_lulusan',
            'cpl_prodi',
            'mata_kuliah',
        ];

        foreach ($obeTables as $table) {
            if (! Schema::hasTable($table)) {
                continue;
            }

            if (! empty($keepKurikulumIds) && Schema::hasColumn($table, 'kurikulum_id')) {
                DB::table($table)->whereNotIn('kurikulum_id', $keepKurikulumIds)->delete();
            } elseif (Schema::hasColumn($table, 'prodi')) {
                DB::table($table)->whereNotIn('prodi', ['S1 Informatika', 'Informatika'])->delete();
            }
        }

        $infKodeMks = Schema::hasTable('mata_kuliah')
            ? DB::table('mata_kuliah')->pluck('kode_mk')->all()
            : [];

        if (Schema::hasTable('rps')) {
            if (! empty($infKodeMks)) {
                DB::table('rps')->whereNotIn('kode_mk', $infKodeMks)->delete();
            } elseif (Schema::hasColumn('rps', 'prodi_id') && $informatikaProdi) {
                DB::table('rps')->where('prodi_id', '!=', $informatikaProdi->id)->delete();
            }
        }

        if (Schema::hasTable('mahasiswas')) {
            DB::table('mahasiswas')->whereNotIn('prodi', ['S1 Informatika', 'Informatika'])->delete();
        }

        if (Schema::hasTable('penilaian_komponens')) {
            DB::table('penilaian_komponens')->whereNotIn('prodi', ['S1 Informatika', 'Informatika'])->delete();
        }

        if (Schema::hasTable('portofolios')) {
            DB::table('portofolios')->whereNotIn('prodi', ['S1 Informatika', 'Informatika'])->delete();
            if (Schema::hasTable('portofolio_details')) {
                $keepPortfolioIds = DB::table('portofolios')->pluck('id')->all();
                DB::table('portofolio_details')->whereNotIn('portofolio_id', $keepPortfolioIds)->delete();
                if (Schema::hasTable('portofolio_verifikasis')) {
                    DB::table('portofolio_verifikasis')->whereNotIn('portofolio_id', $keepPortfolioIds)->delete();
                }
            }
        }

        if (! empty($keepKurikulumIds)) {
            DB::table('kurikulums')->whereNotIn('id', $keepKurikulumIds)->delete();
        }

        if (Schema::hasTable('visi_misi')) {
            DB::table('visi_misi')
                ->where('tipe', 'Prodi')
                ->when(
                    Schema::hasColumn('visi_misi', 'prodi_id') && $informatikaProdi,
                    fn ($q) => $q->where('prodi_id', '!=', $informatikaProdi->id)
                )
                ->delete();

            if ($informatikaProdi && $informatikaProdi->fakultas_id) {
                DB::table('visi_misi')
                    ->where('tipe', 'Fakultas')
                    ->where('fakultas_id', '!=', $informatikaProdi->fakultas_id)
                    ->delete();
            }
        }

        if ($informatikaProdi) {
            DB::table('prodi')->where('id', '!=', $informatikaProdi->id)->delete();
            if (Schema::hasTable('fakultas') && $informatikaProdi->fakultas_id) {
                DB::table('fakultas')->where('id', '!=', $informatikaProdi->fakultas_id)->delete();
            }
        }
    }
};
