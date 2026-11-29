<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('rps_tugas', function (Blueprint $table) {
            if (! Schema::hasColumn('rps_tugas', 'tipe')) {
                $table->string('tipe')->nullable()->after('pertemuan')->default('Tugas');
            }
        });
    }

    public function down(): void
    {
        Schema::table('rps_tugas', function (Blueprint $table) {
            if (Schema::hasColumn('rps_tugas', 'tipe')) {
                $table->dropColumn('tipe');
            }
        });
    }
};
