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
        $driver = Schema::getConnection()->getDriverName();
        if ($driver === 'sqlite') {
            return;
        }

        if (Schema::hasTable('penilaian_komponens')) {
            Schema::table('penilaian_komponens', function (Blueprint $table) {
                $table->text('dosen1')->nullable()->change();
                $table->text('dosen2')->nullable()->change();
                $table->text('dosen3')->nullable()->change();
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        $driver = Schema::getConnection()->getDriverName();
        if ($driver === 'sqlite') {
            return;
        }

        if (Schema::hasTable('penilaian_komponens')) {
            Schema::table('penilaian_komponens', function (Blueprint $table) {
                $table->string('dosen1')->nullable()->change();
                $table->string('dosen2')->nullable()->change();
                $table->string('dosen3')->nullable()->change();
            });
        }
    }
};
