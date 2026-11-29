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
        Schema::table('rps', function (Blueprint $table) {
            if (! Schema::hasColumn('rps', 'distribusi_scalsa')) {
                $table->boolean('distribusi_scalsa')->default(false)->after('catatan_revisi');
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('rps', function (Blueprint $table) {
            if (Schema::hasColumn('rps', 'distribusi_scalsa')) {
                $table->dropColumn('distribusi_scalsa');
            }
        });
    }
};
