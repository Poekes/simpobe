<?php

namespace Tests\Feature;

use App\Models\User;
use Database\Seeders\DosenInformatikaSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AuthenticationTest extends TestCase
{
    use RefreshDatabase;

    public function test_login_screen_can_be_rendered(): void
    {
        $response = $this->get('/login');

        $response->assertStatus(200);
    }

    public function test_users_can_authenticate_using_the_login_screen(): void
    {
        $user = User::factory()->create();

        $response = $this->post('/login', [
            'email' => $user->email,
            'password' => 'password',
        ]);

        $this->assertAuthenticated();
        $response->assertRedirect(route('dashboard', absolute: false));
    }

    public function test_users_can_not_authenticate_with_invalid_password(): void
    {
        $user = User::factory()->create();

        $this->post('/login', [
            'email' => $user->email,
            'password' => 'wrong-password',
        ]);

        $this->assertGuest();
    }

    public function test_seeded_obe_informatika_user_can_authenticate_with_username(): void
    {
        $this->seed(DosenInformatikaSeeder::class);

        $response = $this->post('/login', [
            'email' => 'obe-informatika',
            'password' => 'password',
        ]);

        $this->assertAuthenticated();
        $this->assertSame('obe-informatika@simpobe.ac.id', auth()->user()->email);
        $response->assertRedirect(route('dashboard', absolute: false));
    }

    public function test_seeded_obe_informatika_user_can_authenticate_with_full_email(): void
    {
        $this->seed(DosenInformatikaSeeder::class);

        $response = $this->post('/login', [
            'email' => 'obe-informatika@simpobe.ac.id',
            'password' => 'password',
        ]);

        $this->assertAuthenticated();
        $this->assertSame('obe-informatika@simpobe.ac.id', auth()->user()->email);
        $response->assertRedirect(route('dashboard', absolute: false));
    }

    public function test_seeded_obe_informatika_user_cannot_authenticate_with_wrong_password(): void
    {
        $this->seed(DosenInformatikaSeeder::class);

        $this->post('/login', [
            'email' => 'obe-informatika',
            'password' => 'wrong-password',
        ]);

        $this->assertGuest();
    }
}
