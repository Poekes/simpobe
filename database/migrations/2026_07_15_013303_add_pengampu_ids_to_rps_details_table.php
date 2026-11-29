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
        Schema::table('rps_details', function (Blueprint $table) {
            // Stores JSON array of dosen IDs for multi-pengampu support per row.
            // The existing pengampu_id column is kept for backward compatibility.
            $table->text('pengampu_ids')->nullable()->after('pengampu_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('rps_details', function (Blueprint $table) {
            $table->dropColumn('pengampu_ids');
        });
    }
};
