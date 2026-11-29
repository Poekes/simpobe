<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RpsUjian extends Model
{
    use HasFactory;

    protected $table = 'rps_ujians';

    protected $fillable = [
        'rps_id',
        'tipe',
        'materi',
        'jumlah_soal',
        'tipe_soal',
        'pembuat_id',
    ];

    protected $casts = [
        'materi' => 'array',
    ];

    public function rps(): BelongsTo
    {
        return $this->belongsTo(Rps::class, 'rps_id');
    }

    public function pembuat(): BelongsTo
    {
        return $this->belongsTo(User::class, 'pembuat_id');
    }
}
