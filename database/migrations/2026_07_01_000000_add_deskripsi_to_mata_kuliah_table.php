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
        if (! Schema::hasColumn('mata_kuliah', 'deskripsi')) {
            Schema::table('mata_kuliah', function (Blueprint $table) {
                $table->text('deskripsi')->nullable()->after('nama_mk');
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (Schema::hasColumn('mata_kuliah', 'deskripsi')) {
            Schema::table('mata_kuliah', function (Blueprint $table) {
                $table->dropColumn('deskripsi');
            });
        }
    }
};
