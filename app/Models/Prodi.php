<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Prodi extends Model
{
    use HasFactory;

    protected $table = 'prodi';

    protected $fillable = [
        'fakultas_id',
        'nama_prodi',
        'kode_prodi',
        'jenjang',
    ];

    /**
     * Relasi Many-to-One: Prodi ini dimiliki oleh satu Fakultas.
     */
    public function fakultas(): BelongsTo
    {
        return $this->belongsTo(Fakultas::class, 'fakultas_id', 'id');
    }

    /**
     * Get human readable program label (e.g. Program Sarjana Terapan, Program Diploma, Program Profesi, Program Sarjana)
     */
    public function getProgramLabelAttribute(): string
    {
        $jenjang = strtoupper(trim($this->jenjang ?? ''));
        $nama = strtoupper(trim($this->nama_prodi ?? ''));

        if ($jenjang === 'D4' || str_contains($nama, 'D4')) {
            return 'Program Sarjana Terapan';
        }

        if ($jenjang === 'D3' || str_contains($nama, 'D3')) {
            return 'Program Diploma';
        }

        if ($jenjang === 'PROFESI' || str_contains($nama, 'PROFESI')) {
            return 'Program Profesi';
        }

        if ($jenjang === 'S2' || str_contains($nama, 'S2')) {
            return 'Program Magister';
        }

        if ($jenjang === 'S3' || str_contains($nama, 'S3')) {
            return 'Program Doktor';
        }

        return 'Program Sarjana';
    }

    /**
     * Cari prodi secara fleksibel (pencocokan persis maupun dengan/tanpa prefiks jenjang seperti S1, D3, dll.)
     */
    public static function findByNameFlexible(?string $name): ?self
    {
        $name = trim($name ?? '');
        if (! $name || $name === 'Kosong') {
            return null;
        }

        // 1. Pencocokan langsung pada nama_prodi atau kode_prodi
        $prodi = static::where('nama_prodi', $name)
            ->orWhere('kode_prodi', $name)
            ->first();

        if ($prodi) {
            return $prodi;
        }

        // 2. Pencocokan fleksibel mengabaikan prefiks jenjang (S1, S2, D3, D4, Profesi)
        $clean = trim(preg_replace('/^(S1|S2|D3|D4|Profesi)\s+/i', '', $name));
        if ($clean !== '') {
            $prodi = static::where('nama_prodi', 'like', "%{$clean}%")
                ->orWhere('kode_prodi', 'like', "%{$clean}%")
                ->first();

            if ($prodi) {
                return $prodi;
            }
        }

        return null;
    }

    /**
     * Ambil data prodi aktif tunggal (S1 Informatika).
     */
    public static function current(): ?self
    {
        return static::with('fakultas')
            ->where('nama_prodi', 'S1 Informatika')
            ->orWhere('kode_prodi', 'INF-S1')
            ->first()
            ?? static::with('fakultas')->first();
    }

    /**
     * Ambil nama prodi aktif tunggal.
     */
    public static function currentName(): string
    {
        return static::current()?->nama_prodi ?? 'S1 Informatika';
    }

    /**
     * Ambil kode prodi aktif tunggal.
     */
    public static function currentKode(): string
    {
        return static::current()?->kode_prodi ?? 'INF-S1';
    }

    /**
     * Ambil label jenjang program studi aktif tunggal.
     */
    public static function currentProgramLabel(): string
    {
        return static::current()?->program_label ?? 'Program Sarjana';
    }
}
