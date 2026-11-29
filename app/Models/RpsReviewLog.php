<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RpsReviewLog extends Model
{
    protected $table = 'rps_review_logs';

    protected $fillable = [
        'rps_id',
        'user_id',
        'status',
        'catatan',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function rps(): BelongsTo
    {
        return $this->belongsTo(Rps::class, 'rps_id');
    }
}
