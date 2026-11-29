<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('rps')) {
            Schema::create('rps', function (Blueprint $table) {
                $table->id();
                $table->string('kode_mk');
                $table->foreignId('koordinator_id')->constrained('users');
                $table->text('deskripsi')->nullable();
                $table->json('bahan_kajian')->nullable();
                $table->json('pustaka')->nullable();
                $table->string('prasyarat_kode_mk')->nullable();
                $table->foreignId('user_id')->nullable()->constrained('users');
                $table->foreignId('prodi_id')->nullable()->constrained('prodi');
                $table->string('tahun_ajaran')->nullable();
                $table->boolean('konfirmasi_kaprodi')->default(false);
                $table->string('status_konfirmasi')->default('Pending');
                $table->text('catatan_revisi')->nullable();
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('rps_pengampu')) {
            Schema::create('rps_pengampu', function (Blueprint $table) {
                $table->id();
                $table->foreignId('rps_id')->constrained('rps')->onDelete('cascade');
                $table->foreignId('user_id')->constrained('users');
            });
        }

        if (! Schema::hasTable('rps_details')) {
            Schema::create('rps_details', function (Blueprint $table) {
                $table->id();
                $table->foreignId('rps_id')->constrained('rps')->onDelete('cascade');
                $table->integer('minggu');
                $table->integer('pertemuan');
                $table->string('waktu');
                $table->text('sub_cpmk')->nullable();
                $table->text('indikator')->nullable();
                $table->text('metode_penilaian')->nullable();
                $table->text('metode_pembelajaran')->nullable();
                $table->text('pengalaman_belajar')->nullable();
                $table->text('pustaka')->nullable();
                $table->float('bobot')->default(0);
                $table->foreignId('pengampu_id')->constrained('users');
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('rps_tugas')) {
            Schema::create('rps_tugas', function (Blueprint $table) {
                $table->id();
                $table->foreignId('rps_id')->constrained('rps')->onDelete('cascade');
                $table->json('pertemuan');
                $table->text('tujuan')->nullable();
                $table->text('uraian')->nullable();
                $table->json('kriteria')->nullable();
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('rps_ujians')) {
            Schema::create('rps_ujians', function (Blueprint $table) {
                $table->id();
                $table->foreignId('rps_id')->constrained('rps')->onDelete('cascade');
                $table->enum('tipe', ['UTS', 'UAS']);
                $table->json('materi')->nullable(); // pertemuan - pustaka
                $table->integer('jumlah_soal')->default(0);
                $table->string('tipe_soal')->nullable();
                $table->foreignId('pembuat_id')->nullable()->constrained('users');
                $table->timestamps();
            });
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('rps_ujians');
        Schema::dropIfExists('rps_tugas');
        Schema::dropIfExists('rps_details');
        Schema::dropIfExists('rps_pengampu');
        Schema::dropIfExists('rps');
    }
};
