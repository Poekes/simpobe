<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Tambah kurikulum_id (nullable) ke semua tabel OBE,
     * lalu buat kurikulum default per prodi dan assign data lama ke sana.
     */
    public function up(): void
    {
        // 1. Tambah kolom kurikulum_id (nullable) ke semua tabel OBE
        $tables = ['cpl_prodi', 'profil_lulusan', 'bahan_kajian', 'mata_kuliah', 'cpmk', 'sub_cpmk'];

        foreach ($tables as $table) {
            Schema::table($table, function (Blueprint $blueprint) use ($table) {
                if (! Schema::hasColumn($table, 'kurikulum_id')) {
                    $blueprint->unsignedBigInteger('kurikulum_id')->nullable()->after('id');
                }
            });
        }

        // 2. Buat kurikulum default per prodi yang punya data existing
        // Kumpulkan semua nilai prodi unik dari semua tabel OBE
        $prodiValues = collect();

        foreach (['cpl_prodi', 'profil_lulusan', 'bahan_kajian', 'mata_kuliah', 'cpmk'] as $table) {
            if (Schema::hasColumn($table, 'prodi')) {
                $values = DB::table($table)
                    ->whereNotNull('prodi')
                    ->where('prodi', '!=', '')
                    ->distinct()
                    ->pluck('prodi');

                $prodiValues = $prodiValues->merge($values);
            }
        }

        $prodiValues = $prodiValues->unique()->filter();

        // Untuk setiap nilai prodi (string), cari prodi_id yang cocok atau gunakan prodi_id = 1 sebagai fallback
        foreach ($prodiValues as $prodiString) {
            // Cari prodi_id berdasarkan nama_prodi atau kode_prodi
            $prodi = DB::table('prodi')
                ->where('nama_prodi', $prodiString)
                ->orWhere('kode_prodi', $prodiString)
                ->first();

            $prodiId = $prodi ? $prodi->id : DB::table('prodi')->first()?->id;

            if (! $prodiId) {
                continue;
            }

            // Cek apakah sudah ada kurikulum default untuk prodi ini
            $existing = DB::table('kurikulums')
                ->where('prodi_id', $prodiId)
                ->where('nama_kurikulum', 'like', '%Default%')
                ->first();

            if ($existing) {
                $kurikulumId = $existing->id;
            } else {
                $kurikulumId = DB::table('kurikulums')->insertGetId([
                    'prodi_id' => $prodiId,
                    'nama_kurikulum' => 'Kurikulum '.$prodiString.' (Default)',
                    'tahun' => 2023,
                    'is_aktif' => true,
                    'deskripsi' => 'Kurikulum default dari data yang sudah ada sebelum fitur versioning ditambahkan.',
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            // 3. Assign kurikulum_id ke semua data lama yang prodi-nya cocok
            foreach (['cpl_prodi', 'profil_lulusan', 'bahan_kajian', 'mata_kuliah', 'cpmk'] as $table) {
                if (Schema::hasColumn($table, 'prodi')) {
                    DB::table($table)
                        ->where('prodi', $prodiString)
                        ->whereNull('kurikulum_id')
                        ->update(['kurikulum_id' => $kurikulumId]);
                }
            }
        }

        // 4. Untuk sub_cpmk yang tidak punya kolom prodi, cukup biarkan nullable (assign manual nanti)
        // karena sub_cpmk memang tidak punya kolom prodi di struktur lama

        // 5. Tambah foreign key constraint setelah data diisi
        foreach ($tables as $table) {
            try {
                Schema::table($table, function (Blueprint $blueprint) {
                    $blueprint->foreign('kurikulum_id')
                        ->references('id')
                        ->on('kurikulums')
                        ->onDelete('set null');
                });
            } catch (\Exception $e) {
                // Abaikan jika constraint sudah ada
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $tables = ['cpl_prodi', 'profil_lulusan', 'bahan_kajian', 'mata_kuliah', 'cpmk', 'sub_cpmk'];

        foreach ($tables as $table) {
            Schema::table($table, function (Blueprint $blueprint) use ($table) {
                $blueprint->dropForeign([$table === 'cpl_prodi' ? 'cpl_prodi_kurikulum_id_foreign' : "{$table}_kurikulum_id_foreign"]);
                $blueprint->dropColumn('kurikulum_id');
            });
        }

        // Hapus kurikulum default yang dibuat
        DB::table('kurikulums')->where('nama_kurikulum', 'like', '%Default%')->delete();
    }
};
