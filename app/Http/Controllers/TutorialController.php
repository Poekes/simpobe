<?php

namespace App\Http\Controllers;

use Barryvdh\DomPDF\Facade\Pdf;

class TutorialController extends Controller
{
    public function index()
    {
        return view('tutorial.index');
    }

    public function downloadPdf()
    {
        $pdf = Pdf::loadView('pdf.tutorial-pdf')
            ->setPaper('a4', 'portrait')
            ->setOption(['isHtml5ParserEnabled' => true, 'isRemoteEnabled' => true]);

        return $pdf->stream('Panduan_Tutorial_SIMPOBE_OBE_UHB.pdf');
    }
}
