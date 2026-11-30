<?php

namespace Database\Factories;

use App\Models\WebsiteVisitor;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\WebsiteVisitor>
 */
class WebsiteVisitorFactory extends Factory
{
    protected $model = WebsiteVisitor::class;

    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $userAgent = fake()->userAgent();
        $parsed = WebsiteVisitor::parseUserAgent($userAgent);
        $ip = fake()->ipv4();
        $now = now();

        return [
            'device_token' => (string) Str::uuid(),
            'device_fingerprint' => hash('sha256', $ip.'|'.$userAgent),
            'user_id' => null,
            'user_name' => null,
            'user_role' => 'Guest',
            'prodi' => null,
            'ip_address' => $ip,
            'user_agent' => $userAgent,
            'device_type' => $parsed['device_type'],
            'browser' => $parsed['browser'],
            'platform' => $parsed['platform'],
            'first_url' => 'http://localhost/',
            'last_url' => 'http://localhost/',
            'referer' => null,
            'visit_count' => 1,
            'first_visited_at' => $now,
            'last_visited_at' => $now,
        ];
    }
}
