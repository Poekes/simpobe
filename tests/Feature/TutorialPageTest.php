<?php

namespace Tests\Feature;

use Tests\TestCase;

class TutorialPageTest extends TestCase
{
    public function test_tutorial_page_returns_successful_response(): void
    {
        $response = $this->get('/panduan');

        $response->assertStatus(200);
        $response->assertSee('PANDUAN TUTORIAL SIMPOBE');
        $response->assertSee('Dr. Imam Ahmad Ashari, S.Kom., M.Kom.');
        $response->assertSee('puyerobe');
    }

    public function test_tutorial_pdf_download_returns_pdf_file(): void
    {
        $response = $this->get('/panduan/download');

        $response->assertStatus(200);
        $response->assertHeader('Content-Type', 'application/pdf');
    }
}
