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
        if (! Schema::hasTable('site_settings')) {
            Schema::create('site_settings', function (Blueprint $table) {
                $table->id();
                $table->string('name')->nullable();
                $table->string('title')->nullable();
                $table->string('logo')->nullable();
                $table->string('favicon')->nullable();
                $table->text('description')->nullable();
                $table->text('meta_description')->nullable();
                $table->text('meta_keywords')->nullable();
                $table->timestamps();
            });
        }

        if (\Illuminate\Support\Facades\DB::table('site_settings')->count() === 0) {
            // Insert default settings
            \Illuminate\Support\Facades\DB::table('site_settings')->insert([
                'name' => 'SIMPOBE',
                'title' => 'SIMPOBE - Manajemen Kurikulum OBE',
                'description' => 'Sistem Integrasi Manajemen Penjaminan Outcome-Based Education',
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('site_settings');
    }
};
