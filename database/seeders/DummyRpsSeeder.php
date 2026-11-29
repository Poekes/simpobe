<?php

namespace Database\Seeders;

use App\Models\MataKuliah;
use App\Models\SubCpmk;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DummyRpsSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Buat Dosen
        $dosen1 = User::updateOrCreate(
            ['email' => 'imam@example.com'],
            [
                'name' => 'Imam Ahmad Ashari',
                'password' => Hash::make('password'),
                'role' => 'Dosen',
                'level' => 2,
            ]
        );

        $dosen2 = User::updateOrCreate(
            ['email' => 'retno@example.com'],
            [
                'name' => 'Retno Agus Setiawan',
                'password' => Hash::make('password'),
                'role' => 'Dosen',
                'level' => 2,
            ]
        );

        // 2. Buat Mata Kuliah
        $mk = MataKuliah::updateOrCreate(
            ['kode_mk' => 'IK2201'],
            [
                'nama_mk' => 'Pemrograman berbasis Web',
                'sks' => 3,
                'smt' => 4,
                'sks_teori' => 2,
                'sks_praktik' => 1,
                'prodi' => 'Informatika',
            ]
        );

        // 3. Buat Sub-CPMK Dummy
        for ($i = 1; $i <= 4; $i++) {
            SubCpmk::updateOrCreate(
                ['kode_sub_cpmk' => 'SUB-CPMK-'.$i],
                [
                    'uraian_sub_cpmk' => 'Mahasiswa mampu memahami konsep '.($i == 1 ? 'dasar web' : ($i == 2 ? 'HTML/CSS' : ($i == 3 ? 'Javascript' : 'Backend PHP'))),
                    'prodi' => 'Informatika',
                ]
            );
        }

        $this->command->info('Dummy data for IK2201 created successfully!');
        $this->command->info('Coordinator: Imam Ahmad Ashari');
        $this->command->info('Lecturers: Imam Ahmad Ashari, Retno Agus Setiawan');
    }
}
