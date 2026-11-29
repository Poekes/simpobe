<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class UserAccessLog extends Model
{
    use HasFactory;

    protected $table = 'user_access_logs';

    protected $fillable = [
        'user_id',
        'user_name',
        'prodi',
        'role',
        'ip_address',
        'user_agent',
        'url',
        'method',
        'event_type',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }
}
