<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Sertifikat {{ $certificate->user->name }}</title>
    <style>
        /* Reset dan Base Styles untuk PDF */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "DejaVu Sans", sans-serif;
            color: #333;
            line-height: 1.4;
            font-size: 12pt;
        }

        /* Page Setup untuk PDF */
        @page {
            size: A4 landscape;
            margin: 1cm;
        }

        /* Halaman Container */
        .page {
            width: 100%;
            height: 19cm; /* Fixed height untuk landscape A4 */
            position: relative;
            page-break-after: always;
            page-break-inside: avoid;
        }

        .page:last-child {
            page-break-after: avoid;
        }

        /* ========== HALAMAN DEPAN SERTIFIKAT ========== */
        .certificate-page {
            background: #ffffff;
            position: relative;
            padding: 15pt;
        }

        /* Corner Decorations - Simplified untuk dompdf */
        .corner-decoration {
            position: absolute;
            width: 80pt;
            height: 80pt;
            z-index: 1;
        }

        .corner-top-left {
            top: 0;
            left: 0;
            border-top: 80pt solid #2563eb;
            border-right: 80pt solid transparent;
        }

        .corner-bottom-right {
            bottom: 0;
            right: 0;
            border-bottom: 80pt solid #2563eb;
            border-left: 80pt solid transparent;
        }

        /* Header Section */
        .header {
            position: relative;
            z-index: 2;
            margin-bottom: 20pt;
            overflow: hidden;
        }

        .header-content {
            float: left;
            width: 100%;
        }

        .logo-section {
            float: left;
            width: 60pt;
            height: 50pt;
        }

        .logo {
            width: 50pt;
            height: auto;
            max-height: 50pt;
        }

        .header-text {
            margin-left: 70pt;
            padding-top: 5pt;
        }

        .lpk-name-small {
            font-size: 9pt;
            color: #666;
            margin-bottom: 3pt;
            line-height: 1.2;
        }

        .lpk-name {
            font-size: 11pt;
            font-weight: bold;
            color: #1e3a8a;
            text-transform: uppercase;
            line-height: 1.2;
        }

        /* Content Area */
        .content {
            text-align: center;
            position: relative;
            z-index: 2;
            margin-top: 10pt;
            clear: both;
        }

        .certificate-title {
            font-size: 32pt;
            font-weight: bold;
            margin: 15pt 0 15pt 0;
            color: #1e3a8a;
            line-height: 1;
        }

        .certificate-number {
            display: inline-block;
            background-color: #3b82f6;
            color: #ffffff;
            padding: 5pt 15pt;
            border-radius: 12pt;
            font-size: 9pt;
            font-weight: bold;
            margin-bottom: 10pt;
        }

        .intro-text {
            font-size: 11pt;
            margin-bottom: 8pt;
            line-height: 1.3;
        }

        .participant-name {
            font-size: 30pt;
            font-weight: bold;
            color: #1e3a8a;
            margin: 10pt 0 8pt 0;
            line-height: 1.1;
        }

        .name-underline {
            width: 100pt;
            height: 3pt;
            background-color: #60a5fa;
            margin: 8pt auto 10pt;
            display: block;
        }

        .telah-mengikuti {
            font-size: 12pt;
            text-transform: uppercase;
            letter-spacing: 1pt;
            margin-bottom: 8pt;
            font-weight: bold;
        }

        .program-details {
            font-size: 10pt;
            font-weight: bold;
            margin-bottom: 10pt;
            text-transform: uppercase;
            line-height: 1.4;
        }

        .status {
            font-size: 20pt;
            font-weight: bold;
            letter-spacing: 1.5pt;
            color: #16a34a;
            margin-top: 8pt;
            margin-bottom: 15pt;
        }

        /* Footer untuk halaman sertifikat */
        .certificate-footer {
            position: absolute;
            bottom: 15pt;
            left: 15pt;
            right: 15pt;
            width: calc(100% - 30pt);
            z-index: 2;
        }

        .certificate-footer-content {
            width: 100%;
            overflow: hidden;
        }

        .certificate-issue-date {
            float: left;
            width: 40%;
            font-size: 9pt;
            text-align: left;
        }

        .certificate-signature {
            float: right;
            width: 35%;
            font-size: 9pt;
            text-align: center;
        }

        .certificate-signature-space {
            height: 40pt;
            margin: 8pt 0;
        }

        .certificate-signature-name {
            border-bottom: 1pt solid #333;
            padding-bottom: 2pt;
            font-weight: bold;
            margin-bottom: 3pt;
            display: inline-block;
            min-width: 120pt;
        }

        /* ========== HALAMAN LAMPIRAN KOMPETENSI ========== */
        .competency-page {
            background: #ffffff;
            padding: 15pt;
        }

        .competency-header {
            text-align: center;
            border-bottom: 2pt solid #1e3a8a;
            padding-bottom: 8pt;
            margin-bottom: 20pt;
        }

        .competency-header h2 {
            font-size: 14pt;
            font-weight: bold;
            color: #1e3a8a;
            text-transform: uppercase;
            margin-bottom: 5pt;
            line-height: 1.2;
        }

        .competency-header p {
            font-size: 9pt;
            color: #666;
        }

        .competency-title {
            text-align: center;
            font-size: 14pt;
            font-weight: bold;
            color: #1e3a8a;
            margin-bottom: 15pt;
            text-transform: uppercase;
        }

        .recipient-info {
            text-align: center;
            font-size: 10pt;
            margin-bottom: 20pt;
        }

        /* Table Styles - Optimized untuk dompdf */
        .competency-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 40pt;
            font-size: 9pt;
        }

        .competency-table th {
            background-color: #e0e7ff;
            border: 1pt solid #ccc;
            padding: 6pt;
            font-weight: bold;
            color: #1e3a8a;
            text-align: center;
            vertical-align: middle;
        }

        .competency-table td {
            border: 1pt solid #ccc;
            padding: 6pt;
            text-align: left;
            vertical-align: top;
            line-height: 1.3;
        }

        .competency-table .no-col {
            width: 25pt;
            text-align: center;
        }

        .competency-table .code-col {
            width: 100pt;
            text-align: center;
        }

        /* Footer untuk halaman lampiran */
        .competency-footer {
            position: absolute;
            bottom: 15pt;
            left: 15pt;
            right: 15pt;
            width: calc(100% - 30pt);
        }

        .footer-content {
            width: 100%;
            overflow: hidden;
        }

        .issue-date-section {
            float: left;
            width: 40%;
            font-size: 9pt;
            text-align: left;
        }

        .signature-section {
            float: right;
            width: 35%;
            font-size: 9pt;
            text-align: center;
        }

        .signature-space {
            height: 50pt;
            margin: 10pt 0;
        }

        .signature-name {
            border-bottom: 1pt solid #333;
            padding-bottom: 2pt;
            font-weight: bold;
            margin-bottom: 3pt;
            display: inline-block;
            min-width: 120pt;
        }

        /* Clear floats */
        .clearfix::after {
            content: "";
            display: table;
            clear: both;
        }

        /* Utility Classes */
        .text-center { text-align: center; }
        .text-left { text-align: left; }
        .text-right { text-align: right; }
        .font-bold { font-weight: bold; }
        .uppercase { text-transform: uppercase; }

        /* Print-specific adjustments */
        @media print {
            body { -webkit-print-color-adjust: exact; }
            .page { page-break-after: always; }
            .page:last-child { page-break-after: avoid; }
        }
    </style>
</head>
<body>
    {{-- Halaman 1: Depan Sertifikat --}}
    <div class="page certificate-page">
        <div class="corner-decoration corner-top-left"></div>
        <div class="corner-decoration corner-bottom-right"></div>
        
        <div class="header clearfix">
            <div class="header-content">
                <div class="logo-section">
                    {{-- Logo bisa ditambahkan di sini --}}
                    {{-- <img src="data:image/png;base64,..." class="logo" alt="Logo"> --}}
                    {{-- Atau gunakan path absolut: <img src="{{ public_path('images/logo.png') }}" class="logo" alt="Logo"> --}}
                </div>
                <div class="header-text">
                    <div class="lpk-name-small">LPK Sekolahan Indonesia Digital</div>
                    <div class="lpk-name">LPK SEKOLAHAN INDONESIA DIGITAL</div>
                </div>
            </div>
        </div>

        <div class="content">
            <h1 class="certificate-title">Sertifikat</h1>
            
            <div class="certificate-number">
                NOMOR: {{ $certificate->certificate_number }}
            </div>

            <p class="intro-text">
                Lembaga Pelatihan Kerja Sekolahan Indonesia Digital, menyatakan bahwa:
            </p>
            
            <h2 class="participant-name">{{ $certificate->user->name }}</h2>
            <div class="name-underline"></div>

            <p class="telah-mengikuti">Telah Mengikuti</p>
            
            <div class="program-details">
                PELATIHAN {{ strtoupper($certificate->program->name) }}<br>
                PADA TANGGAL {{ strtoupper(\Carbon\Carbon::parse($certificate->program->start_date)->isoFormat('D MMMM Y')) }} S.D. {{ strtoupper(\Carbon\Carbon::parse($certificate->program->end_date)->isoFormat('D MMMM Y')) }}
            </div>

            <p class="intro-text">dan dinyatakan:</p>
            <p class="status">{{ strtoupper($certificate->status) }}</p>
        </div>

        {{-- Footer dengan tanda tangan untuk halaman pertama --}}
        <div class="certificate-footer">
            <div class="certificate-footer-content clearfix">
                <div class="certificate-issue-date">
                    <p><strong>Diterbitkan di:</strong> Bandung</p>
                    <p><strong>Pada tanggal:</strong> {{ \Carbon\Carbon::parse($certificate->issue_date)->isoFormat('D MMMM Y') }}</p>
                </div>
                <div class="certificate-signature">
                    <p><strong>Direktur LPK<br>Sekolahan Indonesia Digital</strong></p>
                    <div class="certificate-signature-space"></div>
                    <div class="certificate-signature-name">(Nama Direktur)</div>
                    <p>NIP/ID: ...........................</p>
                </div>
            </div>
        </div>
    </div>

    {{-- Halaman 2: Lampiran Unit Kompetensi --}}
    @if($certificate->competencyUnits->isNotEmpty())
    <div class="page competency-page">
        <div class="competency-header">
            <h2>Lampiran Sertifikat Kompetensi</h2>
            <p>Nomor: {{ $certificate->certificate_number }}</p>
        </div>

        <h3 class="competency-title">Daftar Unit Kompetensi</h3>
        
        <div class="recipient-info">
            Diberikan kepada: <span class="font-bold">{{ $certificate->user->name }}</span>
        </div>

        <table class="competency-table">
            <thead>
                <tr>
                    <th class="no-col">No</th>
                    <th class="code-col">Kode Unit</th>
                    <th>Judul Unit Kompetensi</th>
                </tr>
            </thead>
            <tbody>
                @foreach($certificate->competencyUnits as $index => $unit)
                <tr>
                    <td class="no-col">{{ $index + 1 }}</td>
                    <td class="code-col">{{ $unit->unit_code }}</td>
                    <td>{{ $unit->title }}</td>
                </tr>
                @endforeach
            </tbody>
        </table>

        <!--<div class="competency-footer">-->
        <!--    <div class="footer-content clearfix">-->
        <!--        <div class="issue-date-section">-->
        <!--            <p><strong>Diterbitkan di:</strong> Bandung</p>-->
        <!--            <p><strong>Pada tanggal:</strong> {{ \Carbon\Carbon::parse($certificate->issue_date)->isoFormat('D MMMM Y') }}</p>-->
        <!--        </div>-->
        <!--        <div class="signature-section">-->
        <!--            <p><strong>Direktur LPK<br>Sekolahan Indonesia Digital</strong></p>-->
        <!--            <div class="signature-space"></div>-->
        <!--            <div class="signature-name">(Nama Direktur)</div>-->
        <!--            <p>NIP/ID: ...........................</p>-->
        <!--        </div>-->
        <!--    </div>-->
        </div>
    </div>
    @endif
</body>
</html>