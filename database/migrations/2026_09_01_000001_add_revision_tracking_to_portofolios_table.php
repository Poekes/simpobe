<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (Schema::hasTable('portofolios')) {
            Schema::table('portofolios', function (Blueprint $table) {
                if (! Schema::hasColumn('portofolios', 'status_kaprodi')) {
                    $table->string('status_kaprodi')->default('Pending')->after('link_rps');
                }
                if (! Schema::hasColumn('portofolios', 'status_dekan')) {
                    $table->string('status_dekan')->default('Pending')->after('status_kaprodi');
                }
                if (! Schema::hasColumn('portofolios', 'catatan_kaprodi')) {
                    $table->text('catatan_kaprodi')->nullable()->after('status_dekan');
                }
                if (! Schema::hasColumn('portofolios', 'catatan_dekan')) {
                    $table->text('catatan_dekan')->nullable()->after('catatan_kaprodi');
                }
                if (! Schema::hasColumn('portofolios', 'kelas')) {
                    $table->string('kelas')->nullable()->after('angkatan');
                }
                if (! Schema::hasColumn('portofolios', 'verified_kaprodi_at')) {
                    $table->timestamp('verified_kaprodi_at')->nullable()->after('catatan_dekan');
                }
                if (! Schema::hasColumn('portofolios', 'verified_dekan_at')) {
                    $table->timestamp('verified_dekan_at')->nullable()->after('verified_kaprodi_at');
                }
                if (! Schema::hasColumn('portofolios', 'jumlah_revisi')) {
                    $table->integer('jumlah_revisi')->default(0)->after('verified_dekan_at');
                }
                if (! Schema::hasColumn('portofolios', 'revisi_ke')) {
                    $table->integer('revisi_ke')->default(0)->after('jumlah_revisi');
                }
                if (! Schema::hasColumn('portofolios', 'latest_catatan_revisi')) {
                    $table->text('latest_catatan_revisi')->nullable()->after('revisi_ke');
                }
            });
        }

        if (! Schema::hasTable('portofolio_verifikasis')) {
            Schema::create('portofolio_verifikasis', function (Blueprint $table) {
                $table->id();
                $table->unsignedBigInteger('portofolio_id')->nullable();
                $table->string('kode_mk');
                $table->string('angkatan');
                $table->string('role');
                $table->string('verifier_name')->nullable();
                $table->string('status');
                $table->text('catatan')->nullable();
                $table->integer('revisi_ke')->default(0);
                $table->timestamps();
            });
        } else {
            Schema::table('portofolio_verifikasis', function (Blueprint $table) {
                if (! Schema::hasColumn('portofolio_verifikasis', 'revisi_ke')) {
                    $table->integer('revisi_ke')->default(0)->after('catatan');
                }
            });
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('portofolios')) {
            Schema::table('portofolios', function (Blueprint $table) {
                $cols = ['jumlah_revisi', 'revisi_ke', 'latest_catatan_revisi'];
                foreach ($cols as $col) {
                    if (Schema::hasColumn('portofolios', $col)) {
                        $table->dropColumn($col);
                    }
                }
            });
        }
    }
};
