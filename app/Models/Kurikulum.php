<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Kurikulum extends Model
{
    use HasFactory;

    protected $table = 'kurikulums';

    protected $fillable = [
        'prodi_id',
        'nama_kurikulum',
        'tahun',
        'is_aktif',
        'deskripsi',
    ];

    protected function casts(): array
    {
        return [
            'is_aktif' => 'boolean',
            'tahun' => 'integer',
        ];
    }

    public function prodi(): BelongsTo
    {
        return $this->belongsTo(Prodi::class, 'prodi_id');
    }

    public function cpls(): HasMany
    {
        return $this->hasMany(Cpl::class, 'kurikulum_id');
    }

    public function profilLulusans(): HasMany
    {
        return $this->hasMany(ProfilLulusan::class, 'kurikulum_id');
    }

    public function bahanKajians(): HasMany
    {
        return $this->hasMany(BahanKajian::class, 'kurikulum_id');
    }

    public function mataKuliahs(): HasMany
    {
        return $this->hasMany(MataKuliah::class, 'kurikulum_id');
    }

    public function cpmks(): HasMany
    {
        return $this->hasMany(Cpmk::class, 'kurikulum_id');
    }

    public function subCpmks(): HasMany
    {
        return $this->hasMany(SubCpmk::class, 'kurikulum_id');
    }

    public function bkMks(): HasMany
    {
        return $this->hasMany(BkMk::class, 'kurikulum_id');
    }

    public function cplBks(): HasMany
    {
        return $this->hasMany(CplBk::class, 'kurikulum_id');
    }

    public function cplBkMks(): HasMany
    {
        return $this->hasMany(CplBkMk::class, 'kurikulum_id');
    }

    public function cplMks(): HasMany
    {
        return $this->hasMany(CplMk::class, 'kurikulum_id');
    }

    public function cplPls(): HasMany
    {
        return $this->hasMany(CplPl::class, 'kurikulum_id');
    }

    public function metodePenilaians(): HasMany
    {
        return $this->hasMany(MetodePenilaian::class, 'kurikulum_id');
    }

    public function relasiCapaians(): HasMany
    {
        return $this->hasMany(RelasiCapaian::class, 'kurikulum_id');
    }
}
