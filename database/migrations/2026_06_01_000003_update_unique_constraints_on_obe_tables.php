<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Ganti unique constraint lama (per kode) menjadi composite unique
     * (kurikulum_id, kode_xxx) agar kode yang sama boleh ada di kurikulum berbeda.
     */
    public function up(): void
    {
        $mappings = [
            'cpl_prodi' => ['kode_cpl', 'cpl_prodi_kurikulum_kode_unique'],
            'profil_lulusan' => ['kode_pl', 'profil_lulusan_kurikulum_kode_unique'],
            'bahan_kajian' => ['kode_bk', 'bahan_kajian_kurikulum_kode_unique'],
            'mata_kuliah' => ['kode_mk', 'mata_kuliah_kurikulum_kode_unique'],
            'cpmk' => ['kode_cpmk', 'cpmk_kurikulum_kode_unique'],
            'sub_cpmk' => ['kode_sub_cpmk', 'sub_cpmk_kurikulum_kode_unique'],
        ];

        foreach ($mappings as $table => $info) {
            $column = $info[0];
            $newName = $info[1];

            // 1. Coba drop unique index lama
            try {
                Schema::table($table, function (Blueprint $blueprint) use ($column) {
                    $blueprint->dropUnique([$column]);
                });
            } catch (\Exception $e) {
                // Abaikan jika sudah di-drop
            }

            // 2. Coba tambah unique index baru
            try {
                Schema::table($table, function (Blueprint $blueprint) use ($newName, $column) {
                    $blueprint->unique(['kurikulum_id', $column], $newName);
                });
            } catch (\Exception $e) {
                // Abaikan jika sudah ada
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $mappings = [
            'cpl_prodi' => ['kode_cpl', 'cpl_prodi_kurikulum_kode_unique'],
            'profil_lulusan' => ['kode_pl', 'profil_lulusan_kurikulum_kode_unique'],
            'bahan_kajian' => ['kode_bk', 'bahan_kajian_kurikulum_kode_unique'],
            'mata_kuliah' => ['kode_mk', 'mata_kuliah_kurikulum_kode_unique'],
            'cpmk' => ['kode_cpmk', 'cpmk_kurikulum_kode_unique'],
            'sub_cpmk' => ['kode_sub_cpmk', 'sub_cpmk_kurikulum_kode_unique'],
        ];

        foreach ($mappings as $table => $info) {
            $column = $info[0];
            $newName = $info[1];

            try {
                Schema::table($table, function (Blueprint $blueprint) use ($newName) {
                    $blueprint->dropUnique($newName);
                });
            } catch (\Exception $e) {
                // Abaikan jika sudah di-drop
            }

            try {
                Schema::table($table, function (Blueprint $blueprint) use ($column) {
                    $blueprint->unique($column);
                });
            } catch (\Exception $e) {
                // Abaikan jika sudah ada
            }
        }
    }
};
