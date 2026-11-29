<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('visi_misi')) {
            Schema::create('visi_misi', function (Blueprint $table) {
                $table->id();
                $table->enum('tipe', ['Universitas', 'Fakultas', 'Prodi']);
                $table->foreignId('fakultas_id')->nullable()->constrained('fakultas')->onDelete('cascade');
                $table->foreignId('prodi_id')->nullable()->constrained('prodi')->onDelete('cascade');
                $table->text('visi');
                $table->text('misi');
                $table->text('tujuan')->nullable();
                $table->text('sasaran')->nullable();
                $table->timestamps();
            });
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('visi_misi');
    }
};
