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
        Schema::create('website_visitors', function (Blueprint $table) {
            $table->id();
            $table->string('device_token', 64)->unique();
            $table->string('device_fingerprint', 64)->nullable()->index();
            $table->foreignId('user_id')->nullable()->index()->constrained('users')->nullOnDelete();
            $table->string('user_name')->nullable();
            $table->string('user_role', 60)->nullable();
            $table->string('prodi')->nullable();
            $table->string('ip_address', 45)->nullable()->index();
            $table->text('user_agent')->nullable();
            $table->string('device_type', 30)->default('Desktop')->index();
            $table->string('browser', 60)->nullable();
            $table->string('platform', 60)->nullable();
            $table->string('first_url', 500)->nullable();
            $table->string('last_url', 500)->nullable();
            $table->string('referer', 500)->nullable();
            $table->unsignedInteger('visit_count')->default(1);
            $table->timestamp('first_visited_at')->useCurrent()->index();
            $table->timestamp('last_visited_at')->nullable()->index();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('website_visitors');
    }
};
