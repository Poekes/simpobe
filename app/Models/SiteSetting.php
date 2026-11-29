<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SiteSetting extends Model
{
    protected $fillable = [
        'name',
        'title',
        'logo',
        'university_logo',
        'favicon',
        'description',
        'meta_description',
        'meta_keywords',
    ];

    public static function get()
    {
        return self::first() ?: new self;
    }
}
