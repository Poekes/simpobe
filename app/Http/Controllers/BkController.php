<?php

namespace App\Http\Controllers;

class BkController extends Controller
{
    /**
     * Menampilkan daftar bahan kajian.
     */
    public function index()
    {
        return view('bk.index');
    }
}
