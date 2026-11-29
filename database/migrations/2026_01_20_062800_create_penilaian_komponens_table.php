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
        if (! Schema::hasTable('penilaian_komponens')) {
            Schema::create('penilaian_komponens', function (Blueprint $table) {
                $table->id();
                $table->string('nim')->nullable();
                $table->string('kode_mk')->nullable();
                $table->unsignedBigInteger('user_id')->nullable();
                $table->string('smt')->nullable();
                $table->string('tahun_akademik')->nullable();
                $table->decimal('kehadiran', 5, 2)->default(0);
                $table->decimal('tugas', 5, 2)->default(0);
                $table->decimal('kuiz', 5, 2)->default(0);
                $table->decimal('praktik', 5, 2)->default(0);
                $table->decimal('uts', 5, 2)->default(0);
                $table->decimal('uas', 5, 2)->default(0);
                $table->decimal('nilai_mbkm', 5, 2)->default(0);
                $table->decimal('nilai_akhir', 5, 2)->default(0);
                $table->string('nilai_huruf')->nullable();
                $table->string('nik')->nullable();
                $table->string('dosen1')->nullable();
                $table->string('dosen2')->nullable();
                $table->string('dosen3')->nullable();
                $table->string('prodi')->nullable();
                $table->timestamps();
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('penilaian_komponens');
    }
};
