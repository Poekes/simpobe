<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RpsTugas extends Model
{
    use HasFactory;

    protected $table = 'rps_tugas';

    protected $fillable = [
        'rps_id',
        'pertemuan',
        'tipe',
        'tujuan',
        'uraian',
        'kriteria',
    ];

    protected $casts = [
        'pertemuan' => 'array',
        'kriteria' => 'array',
    ];

    public function rps(): BelongsTo
    {
        return $this->belongsTo(Rps::class, 'rps_id');
    }
}
