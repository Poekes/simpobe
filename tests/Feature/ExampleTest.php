<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class ExampleTest extends TestCase
{
    /**
     * A basic test example.
     */
    public function test_the_application_returns_a_successful_response(): void
    {
        if (! Schema::hasTable('site_settings')) {
            Schema::create('site_settings', function ($table) {
                $table->id();
                $table->string('app_name')->nullable();
                $table->string('university_name')->nullable();
                $table->string('university_logo')->nullable();
                $table->timestamps();
            });
        }

        $response = $this->get('/');

        $response->assertStatus(200);
    }
}
