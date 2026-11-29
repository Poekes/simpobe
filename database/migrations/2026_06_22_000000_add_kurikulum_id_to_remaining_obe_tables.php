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
            'bk_mk',
            'cpl_bk',
            'cpl_bk_mk',
            'cpl_cpmk',
            'cpl_mk',
            'cpl_pl',
            'metode_penilaian',
            'organisasi_mk',
            'pemetaan_mk_cpl_cpmk',
            'relasi_capaian',
        ];

        foreach ($tables as $table) {
            Schema::table($table, function (Blueprint $blueprint) use ($table) {
                if (! Schema::hasColumn($table, 'kurikulum_id')) {
                    $blueprint->unsignedBigInteger('kurikulum_id')->nullable()->after('id');
                }
            });
        }

        foreach ($tables as $table) {
            try {
                Schema::table($table, function (Blueprint $blueprint) {
                    $blueprint->foreign('kurikulum_id')
                        ->references('id')
                        ->on('kurikulums')
                        ->onDelete('set null');
                });
            } catch (\Exception $e) {
                // Ignore if constraint already exists
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $tables = [
            'bk_mk',
            'cpl_bk',
            'cpl_bk_mk',
            'cpl_cpmk',
            'cpl_mk',
            'cpl_pl',
            'metode_penilaian',
            'organisasi_mk',
            'pemetaan_mk_cpl_cpmk',
            'relasi_capaian',
        ];

        foreach ($tables as $table) {
            try {
                Schema::table($table, function (Blueprint $blueprint) use ($table) {
                    $blueprint->dropForeign(["{$table}_kurikulum_id_foreign"]);
                });
            } catch (\Exception $e) {
                // Ignore if foreign key doesn't exist
            }

            try {
                Schema::table($table, function (Blueprint $blueprint) {
                    $blueprint->dropColumn('kurikulum_id');
                });
            } catch (\Exception $e) {
                // Ignore if column doesn't exist
            }
        }
    }
};
