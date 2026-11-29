<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laporan Ketercapaian CPL Mahasiswa</title>
    <style>
        body {
            font-family: 'Helvetica', 'Arial', sans-serif;
            line-height: 1.4;
            font-size: 10px;
            color: #000;
            margin: 0;
            padding: 10px;
        }

        .header {
            text-align: center;
            margin-bottom: 20px;
        }

        .header h1 {
            font-size: 18px;
            font-weight: bold;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .header p {
            font-size: 11px;
            margin: 5px 0 0 0;
            color: #4b5563;
        }

        .divider {
            height: 3px;
            background-color: #3b82f6;
            width: 150px;
            margin: 8px auto 0 auto;
            border-radius: 2px;
        }

        .section-title {
            font-size: 12px;
            font-weight: bold;
            color: #1e3a8a;
            border-bottom: 2px solid #1e3a8a;
            padding-bottom: 4px;
            margin-top: 15px;
            margin-bottom: 10px;
            text-transform: uppercase;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 15px;
        }

        th, td {
            border: 1px solid #9ca3af;
            padding: 6px;
            vertical-align: middle;
            text-align: center;
        }

        th {
            background-color: #f3f4f6;
            font-weight: bold;
        }

        .text-left {
            text-align: left;
        }

        .font-bold {
            font-weight: bold;
        }

        .text-red {
            color: #dc2626;
            font-weight: bold;
        }

        .bg-blue-50 {
            background-color: #eff6ff;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Laporan Ketercapaian CPL Mahasiswa</h1>
        <p>Program Studi: {{ $prodi }} | Angkatan: {{ $angkatan }} @if(!empty($kelas)) | Kelas: {{ $kelas }} @endif | Kurikulum: {{ $kurikulum->nama_kurikulum ?? '-' }}</p>
        <div class="divider"></div>
    </div>

    <div>
        <div class="section-title">I. Hasil Ketercapaian CPL Per Mahasiswa</div>
        <table>
            <thead>
                <tr>
                    <th style="width: 5%;">No</th>
                    <th style="width: 15%;">NIM</th>
                    <th style="width: 35%;">Nama Lengkap Mahasiswa</th>
                    @foreach($list_cpl as $cpl)
                        <th class="bg-blue-50" style="color: #1e40af;">
                            {{ $cpl->kode_cpl }}
                        </th>
                    @endforeach
                </tr>
            </thead>
            <tbody>
                @foreach($search_results as $index => $mhs)
                    <tr>
                        <td>{{ $index + 1 }}</td>
                        <td style="font-family: monospace;">{{ $mhs['nim'] }}</td>
                        <td class="text-left" style="text-transform: uppercase;">{{ $mhs['nama'] }}</td>
                        @foreach($list_cpl as $cpl)
                            @php 
                                $val = $mhs['cpl'][$cpl->kode_cpl]; 
                            @endphp
                            <td style="font-family: monospace;" class="{{ $val != '-' && $val < 40 ? 'text-red' : '' }}">
                                {{ $val }}
                            </td>
                        @endforeach
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>

    @php
        $chartData = [];
        $total_mhs = count($search_results);
        foreach ($list_cpl as $cpl) {
            $avgCpl = collect($search_results)->avg(function($item) use ($cpl) {
                return (float) $item['cpl'][$cpl->kode_cpl];
            });
            $chartData[$cpl->kode_cpl] = round($avgCpl, 2);
        }
        $N = count($list_cpl);
    @endphp

    @if($N > 0)
        @php
            // Generate Bar Chart SVG
            $barSvg = '<svg xmlns="http://www.w3.org/2000/svg" width="320" height="230">';
            foreach ([0, 20, 40, 60, 80, 100] as $gridVal) {
                $y = 200 - (180 * ($gridVal / 100));
                $barSvg .= '<line x1="30" y1="' . $y . '" x2="310" y2="' . $y . '" stroke="#cbd5e1" stroke-width="0.5" />';
                $barSvg .= '<text x="25" y="' . ($y + 3) . '" text-anchor="end" font-family="Helvetica, Arial, sans-serif" font-size="8" fill="#64748b">' . $gridVal . '</text>';
            }

            $thresholdY = 200 - (180 * (40 / 100));
            $barSvg .= '<line x1="30" y1="' . $thresholdY . '" x2="310" y2="' . $thresholdY . '" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="3,3" />';
            $barSvg .= '<text x="313" y="' . ($thresholdY + 3) . '" text-anchor="start" font-family="Helvetica, Arial, sans-serif" font-size="7" font-weight="bold" fill="#dc2626">40</text>';

            $barWidth = 20;
            $totalBarsWidth = $N * $barWidth;
            $totalSpacing = 280 - $totalBarsWidth;
            $spacing = $N > 1 ? $totalSpacing / ($N + 1) : $totalSpacing / 2;

            foreach ($list_cpl as $index => $cpl) {
                $val = $chartData[$cpl->kode_cpl] ?? 0;
                $h = 180 * ($val / 100);
                $barX = 30 + $spacing + ($index * ($barWidth + $spacing));
                $barY = 200 - $h;
                $color = $val < 40 ? '#ef4444' : '#3b82f6';

                $barSvg .= '<rect x="' . $barX . '" y="' . $barY . '" width="' . $barWidth . '" height="' . $h . '" fill="' . $color . '" rx="2" ry="2" />';
                $barSvg .= '<text x="' . ($barX + $barWidth/2) . '" y="' . ($barY - 4) . '" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="8" font-weight="bold" fill="#334155">' . $val . '</text>';
                $barSvg .= '<text x="' . ($barX + $barWidth/2) . '" y="215" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="8" font-weight="bold" fill="#475569">' . $cpl->kode_cpl . '</text>';
            }
            $barSvg .= '</svg>';

            // Generate Radar Chart SVG
            $radarSvg = '<svg xmlns="http://www.w3.org/2000/svg" width="320" height="230">';
            $Xc = 160;
            $Yc = 115;
            $R = 80;

            foreach ([20, 40, 60, 80, 100] as $level) {
                $r = $R * ($level / 100);
                $points = [];
                for ($i = 0; $i < $N; $i++) {
                    $angle = -pi() / 2 + ($i * 2 * pi() / $N);
                    $x = $Xc + $r * cos($angle);
                    $y = $Yc + $r * sin($angle);
                    $points[] = "$x,$y";
                }
                $points_str = implode(' ', $points);
                $radarSvg .= '<polygon points="' . $points_str . '" fill="none" stroke="#cbd5e1" stroke-width="0.5" />';
            }

            for ($i = 0; $i < $N; $i++) {
                $angle = -pi() / 2 + ($i * 2 * pi() / $N);
                $x = $Xc + $R * cos($angle);
                $y = $Yc + $R * sin($angle);
                $radarSvg .= '<line x1="' . $Xc . '" y1="' . $Yc . '" x2="' . $x . '" y2="' . $y . '" stroke="#cbd5e1" stroke-width="0.5" />';
            }

            foreach ($list_cpl as $index => $cpl) {
                $angle = -pi() / 2 + ($index * 2 * pi() / $N);
                $x = $Xc + ($R + 15) * cos($angle);
                $y = $Yc + ($R + 10) * sin($angle);
                
                $text_anchor = 'middle';
                if (cos($angle) > 0.1) {
                    $text_anchor = 'start';
                } elseif (cos($angle) < -0.1) {
                    $text_anchor = 'end';
                }
                $dy = '4';
                if (sin($angle) < -0.8) {
                    $dy = '-5';
                } elseif (sin($angle) > 0.8) {
                    $dy = '12';
                }
                $radarSvg .= '<text x="' . $x . '" y="' . $y . '" dy="' . $dy . '" text-anchor="' . $text_anchor . '" font-family="Helvetica, Arial, sans-serif" font-size="8" font-weight="bold" fill="#475569">' . $cpl->kode_cpl . '</text>';
            }

            $data_points = [];
            foreach ($list_cpl as $index => $cpl) {
                $val = $chartData[$cpl->kode_cpl] ?? 0;
                $r = $R * ($val / 100);
                $angle = -pi() / 2 + ($index * 2 * pi() / $N);
                $x = $Xc + $r * cos($angle);
                $y = $Yc + $r * sin($angle);
                $data_points[] = "$x,$y";
            }
            $data_points_str = implode(' ', $data_points);
            $radarSvg .= '<polygon points="' . $data_points_str . '" fill="rgba(79, 70, 229, 0.15)" stroke="rgb(79, 70, 229)" stroke-width="1.5" />';

            foreach ($list_cpl as $index => $cpl) {
                $val = $chartData[$cpl->kode_cpl] ?? 0;
                $r = $R * ($val / 100);
                $angle = -pi() / 2 + ($index * 2 * pi() / $N);
                $x = $Xc + $r * cos($angle);
                $y = $Yc + $r * sin($angle);
                $color = $val < 40 ? '#dc2626' : 'rgb(79, 70, 229)';
                $radarSvg .= '<circle cx="' . $x . '" cy="' . $y . '" r="3" fill="' . $color . '" stroke="#fff" stroke-width="0.75" />';
            }
            $radarSvg .= '</svg>';
        @endphp

        <div style="margin-top: 15px; width: 100%;">
            <div class="section-title">II. Grafik Ketercapaian CPL (%)</div>
            <table style="width: 100%; border: none; border-collapse: collapse; margin-top: 5px;" class="no-border">
                <tr style="border: none;">
                    <td style="width: 50%; border: none; padding: 0 10px 0 0; vertical-align: top; text-align: center;">
                        <div style="text-align: center; font-weight: bold; font-size: 10px; margin-bottom: 8px; color: #475569;">Grafik Batang Ketercapaian CPL (%)</div>
                        <img src="data:image/svg+xml;base64,{{ base64_encode($barSvg) }}" width="320" height="230" style="display: block; margin: auto;" />
                    </td>
                    <td style="width: 50%; border: none; padding: 0 0 0 10px; vertical-align: top; text-align: center;">
                        <div style="text-align: center; font-weight: bold; font-size: 10px; margin-bottom: 8px; color: #475569;">Radar Ketercapaian CPL</div>
                        <img src="data:image/svg+xml;base64,{{ base64_encode($radarSvg) }}" width="320" height="230" style="display: block; margin: auto;" />
                    </td>
                </tr>
            </table>
        </div>
    @endif

    @if(!empty($analisisData['summary']) && $analisisData['summary']['total_mahasiswa'] > 0)
        <div style="page-break-before: always; margin-top: 15px;">
            <div class="section-title">III. Analisis Ketercapaian CPL & Rencana Tindak Lanjut (RTL)</div>
            
            <table style="width: 100%; margin-bottom: 15px;">
                <tr style="background-color: #f8fafc;">
                    <td style="width: 25%; font-weight: bold; text-align: left; padding: 8px;">Rata-Rata CPL Prodi:</td>
                    <td style="width: 25%; font-weight: bold; text-align: center; color: #1e40af; padding: 8px; font-size: 11px;">{{ $analisisData['summary']['rata_rata_keseluruhan'] }} / 100</td>
                    <td style="width: 25%; font-weight: bold; text-align: left; padding: 8px;">Kategori Ketercapaian:</td>
                    <td style="width: 25%; font-weight: bold; text-align: center; padding: 8px;">{{ $analisisData['summary']['kategori_keseluruhan'] }}</td>
                </tr>
                <tr>
                    <td style="font-weight: bold; text-align: left; padding: 8px;">CPL Tertinggi:</td>
                    <td style="text-align: center; color: #166534; font-weight: bold; padding: 8px;">
                        {{ $analisisData['summary']['cpl_tertinggi']['kode_cpl'] ?? '-' }} ({{ $analisisData['summary']['cpl_tertinggi']['rata_rata'] ?? 0 }})
                    </td>
                    <td style="font-weight: bold; text-align: left; padding: 8px;">CPL Perlu Perhatian:</td>
                    <td style="text-align: center; color: #991b1b; font-weight: bold; padding: 8px;">
                        {{ $analisisData['summary']['cpl_terendah']['kode_cpl'] ?? '-' }} ({{ $analisisData['summary']['cpl_terendah']['rata_rata'] ?? 0 }})
                    </td>
                </tr>
            </table>

            <div style="font-weight: bold; margin-bottom: 5px; color: #1e3a8a;">Evaluasi Rinci Per CPL & Rekomendasi:</div>
            <table>
                <thead>
                    <tr style="background-color: #f1f5f9;">
                        <th style="width: 10%;">Kode CPL</th>
                        <th style="width: 30%; text-align: left;">Deskripsi CPL</th>
                        <th style="width: 10%;">Rerata</th>
                        <th style="width: 15%;">Ketuntasan (≥40)</th>
                        <th style="width: 15%;">Kategori</th>
                        <th style="width: 20%; text-align: left;">Rekomendasi Tindak Lanjut</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($analisisData['details'] as $detail)
                        <tr>
                            <td style="font-weight: bold; font-family: monospace;">{{ $detail['kode_cpl'] }}</td>
                            <td style="text-align: left;">{{ $detail['deskripsi_cpl'] }}</td>
                            <td style="font-weight: bold;" class="{{ $detail['rata_rata'] < 40 ? 'text-red' : '' }}">{{ $detail['rata_rata'] }}</td>
                            <td>{{ $detail['mhs_tuntas_count'] }} / {{ $analisisData['summary']['total_mahasiswa'] }} ({{ $detail['mhs_tuntas_percent'] }}%)</td>
                            <td>{{ $detail['status_target'] }}</td>
                            <td style="text-align: left; font-style: italic;">{{ $detail['rekomendasi'] }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>

            @if(!empty($analisisData['mhs_perlu_perhatian']) && count($analisisData['mhs_perlu_perhatian']) > 0)
                <div style="font-weight: bold; margin-top: 10px; margin-bottom: 5px; color: #991b1b;">Daftar Mahasiswa Memerlukan Pendampingan / Remedi ({{ count($analisisData['mhs_perlu_perhatian']) }} Mahasiswa):</div>
                <table>
                    <thead>
                        <tr style="background-color: #fef2f2;">
                            <th style="width: 5%;">No</th>
                            <th style="width: 15%;">NIM</th>
                            <th style="width: 25%; text-align: left;">Nama Mahasiswa</th>
                            <th style="width: 15%;">Rerata Terambil</th>
                            <th style="width: 25%; text-align: left;">CPL Belum Tuntas (<40)</th>
                            <th style="width: 15%; text-align: left;">Status Remedi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($analisisData['mhs_perlu_perhatian'] as $idx => $mhsFail)
                            <tr>
                                <td>{{ $idx + 1 }}</td>
                                <td style="font-family: monospace; font-weight: bold;">{{ $mhsFail['nim'] }}</td>
                                <td style="text-align: left; text-transform: uppercase;">{{ $mhsFail['nama'] }}</td>
                                <td style="font-family: monospace; font-weight: bold;">{{ $mhsFail['rata_rata_cpl'] }}</td>
                                <td style="text-align: left; color: #dc2626;">
                                    @foreach($mhsFail['failed_cpls'] as $fItem)
                                        <span style="font-weight: bold; font-family: monospace;">{{ $fItem['kode_cpl'] }}: {{ $fItem['nilai'] }}</span>{{ !$loop->last ? ', ' : '' }}
                                    @endforeach
                                </td>
                                <td style="text-align: left; font-style: italic;">{{ $mhsFail['catatan'] }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            @endif

            <div style="font-weight: bold; margin-top: 10px; margin-bottom: 5px; color: #1e3a8a;">Matriks Rencana Tindak Lanjut (RTL) Mutu Pembelajaran:</div>
            <table>
                <thead>
                    <tr style="background-color: #f1f5f9;">
                        <th style="width: 12%;">Prioritas</th>
                        <th style="width: 25%; text-align: left;">Aspek Evaluasi</th>
                        <th style="width: 40%; text-align: left;">Rencana Tindakan</th>
                        <th style="width: 23%; text-align: left;">Target Output</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($analisisData['rencana_tindak_lanjut'] as $rtl)
                        <tr>
                            <td style="font-weight: bold;">{{ $rtl['prioritas'] }}</td>
                            <td style="text-align: left; font-weight: bold;">{{ $rtl['aspek'] }}</td>
                            <td style="text-align: left;">{{ $rtl['tindakan'] }}</td>
                            <td style="text-align: left; color: #166534; font-weight: bold;">{{ $rtl['target'] }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @endif

    <table style="width: 100%; border: none; margin-top: 40px;" class="no-border">
        <tr style="border: none;">
            <td style="width: 60%; border: none; text-align: left;"></td>
            <td style="width: 40%; border: none; text-align: center; font-size: 11px;">
                <p>Dicetak Pada: {{ date('d F Y') }}</p>
                <p style="margin-top: 5px;">Ketua Program Studi {{ $prodi }},</p>
                <div style="height: 60px;"></div>
                <p style="font-weight: bold; text-decoration: underline; text-transform: uppercase; margin-bottom: 2px;">
                    @if($kaprodi)
                        {{ ($kaprodi->profil->gelar_depan ? $kaprodi->profil->gelar_depan . ' ' : '') . $kaprodi->name . ($kaprodi->profil->gelar_belakang ? ', ' . $kaprodi->profil->gelar_belakang : '') }}
                    @else
                        ( __________________________ )
                    @endif
                </p>
                <p style="margin: 0;">NIDN. {{ $kaprodi->profil->nidn ?? '..........................' }}</p>
            </td>
        </tr>
    </table>

</body>
</html>
