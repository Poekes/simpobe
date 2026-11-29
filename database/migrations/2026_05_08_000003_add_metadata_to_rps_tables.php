<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('rps', function (Blueprint $table) {
            if (! Schema::hasColumn('rps', 'user_id')) {
                $table->foreignId('user_id')->nullable()->constrained('users');
            }
            if (! Schema::hasColumn('rps', 'prodi_id')) {
                $table->foreignId('prodi_id')->nullable()->constrained('prodi');
            }
        });

        Schema::table('rps_details', function (Blueprint $table) {
            $table->string('waktu')->change();
        });

        Schema::table('rps_ujians', function (Blueprint $table) {
            $table->foreignId('pembuat_id')->nullable()->change();
        });
    }

    public function down(): void
    {
        Schema::table('rps', function (Blueprint $table) {
            $table->dropColumn(['user_id', 'prodi_id']);
        });
    }
};
