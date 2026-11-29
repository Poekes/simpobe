<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        $tables = [
            'cpl_prodi',
            'profil_lulusan',
            'bahan_kajian',
            'mata_kuliah',
            'cpmk',
            'sub_cpmk',
            'relasi_capaian',
            'metode_penilaian',
        ];

        foreach ($tables as $table) {
            Schema::table($table, function (Blueprint $blueprint) use ($table) {
                if (! Schema::hasColumn($table, 'prodi')) {
                    $blueprint->string('prodi', 100)->nullable();
                }
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $tables = [
            'cpl_prodi',
            'profil_lulusan',
            'bahan_kajian',
            'mata_kuliah',
            'cpmk',
            'sub_cpmk',
            'relasi_capaian',
            'metode_penilaian',
        ];

        foreach ($tables as $table) {
            Schema::table($table, function (Blueprint $blueprint) use ($table) {
                if (Schema::hasColumn($table, 'prodi')) {
                    $blueprint->dropColumn('prodi');
                }
            });
        }
    }
};
