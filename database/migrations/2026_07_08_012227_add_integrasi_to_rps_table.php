<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('rps', function (Blueprint $table) {
            if (! Schema::hasColumn('rps', 'integrasi_penelitian')) {
                $table->boolean('integrasi_penelitian')->default(false)->after('pustaka');
            }
            if (! Schema::hasColumn('rps', 'integrasi_pkm')) {
                $table->boolean('integrasi_pkm')->default(false)->after('integrasi_penelitian');
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('rps', function (Blueprint $table) {
            if (Schema::hasColumn('rps', 'integrasi_penelitian')) {
                $table->dropColumn('integrasi_penelitian');
            }
            if (Schema::hasColumn('rps', 'integrasi_pkm')) {
                $table->dropColumn('integrasi_pkm');
            }
        });
    }
};
