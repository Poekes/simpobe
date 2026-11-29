<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RpsDetail extends Model
{
    use HasFactory;

    protected $table = 'rps_details';

    protected $fillable = [
        'rps_id',
        'minggu',
        'pertemuan',
        'waktu',
        'sub_cpmk',
        'indikator',
        'metode_penilaian',
        'metode_pembelajaran',
        'pengalaman_belajar',
        'pustaka',
        'bobot',
        'pengampu_id',
        'pengampu_ids',
    ];

    protected $casts = [
        //
    ];

    public function rps(): BelongsTo
    {
        return $this->belongsTo(Rps::class, 'rps_id');
    }

    public function pengampu(): BelongsTo
    {
        return $this->belongsTo(User::class, 'pengampu_id');
    }

    public function subCpmkModel(): BelongsTo
    {
        return $this->belongsTo(SubCpmk::class, 'sub_cpmk', 'kode_sub_cpmk');
    }
}
