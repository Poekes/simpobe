<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class WebsiteVisitor extends Model
{
    /** @use HasFactory<\Database\Factories\WebsiteVisitorFactory> */
    use HasFactory;

    protected $table = 'website_visitors';

    protected $fillable = [
        'device_token',
        'device_fingerprint',
        'user_id',
        'user_name',
        'user_role',
        'prodi',
        'ip_address',
        'user_agent',
        'device_type',
        'browser',
        'platform',
        'first_url',
        'last_url',
        'referer',
        'visit_count',
        'first_visited_at',
        'last_visited_at',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'visit_count' => 'integer',
            'first_visited_at' => 'datetime',
            'last_visited_at' => 'datetime',
        ];
    }

    /**
     * Get the authenticated user associated with this device, if any.
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    /**
     * Parse user-agent details into device type, browser, and platform.
     *
     * @return array{device_type: string, browser: string, platform: string}
     */
    public static function parseUserAgent(?string $userAgent): array
    {
        $agent = trim((string) $userAgent);

        if ($agent === '') {
            return [
                'device_type' => 'Desktop',
                'browser' => 'Tidak Diketahui',
                'platform' => 'Tidak Diketahui',
            ];
        }

        $deviceType = 'Desktop';

        if (preg_match('/bot|crawl|spider|slurp|mediapartners|curl|wget|python|postman|insomnia/i', $agent) === 1) {
            $deviceType = 'Bot';
        } elseif (preg_match('/iPad|Tablet|PlayBook|Silk/i', $agent) === 1 || (str_contains($agent, 'Android') && ! str_contains($agent, 'Mobile'))) {
            $deviceType = 'Tablet';
        } elseif (preg_match('/Mobile|iPhone|iPod|Android|BlackBerry|IEMobile|Opera Mini/i', $agent) === 1) {
            $deviceType = 'Mobile';
        }

        $browser = 'Lainnya';

        if (str_contains($agent, 'Edg/') || str_contains($agent, 'EdgA/') || str_contains($agent, 'EdgiOS/')) {
            $browser = 'Edge';
        } elseif (str_contains($agent, 'OPR/') || str_contains($agent, 'Opera')) {
            $browser = 'Opera';
        } elseif (str_contains($agent, 'SamsungBrowser')) {
            $browser = 'Samsung Internet';
        } elseif (str_contains($agent, 'Chrome') || str_contains($agent, 'CriOS')) {
            $browser = 'Chrome';
        } elseif (str_contains($agent, 'Firefox') || str_contains($agent, 'FxiOS')) {
            $browser = 'Firefox';
        } elseif (str_contains($agent, 'Safari')) {
            $browser = 'Safari';
        } elseif (stripos($agent, 'curl') !== false) {
            $browser = 'cURL';
        }

        $platform = 'Lainnya';

        if (str_contains($agent, 'Windows')) {
            $platform = 'Windows';
        } elseif (str_contains($agent, 'iPhone') || str_contains($agent, 'iPad') || str_contains($agent, 'iPod')) {
            $platform = 'iOS';
        } elseif (str_contains($agent, 'Android')) {
            $platform = 'Android';
        } elseif (str_contains($agent, 'Macintosh') || str_contains($agent, 'Mac OS')) {
            $platform = 'macOS';
        } elseif (str_contains($agent, 'CrOS')) {
            $platform = 'ChromeOS';
        } elseif (str_contains($agent, 'Linux')) {
            $platform = 'Linux';
        }

        return [
            'device_type' => $deviceType,
            'browser' => $browser,
            'platform' => $platform,
        ];
    }
}
