<%@page import="dao.BukuDAO"%>
<%@page import="dao.SiswaDAO"%>
<%@page import="dao.RiwayatDAO"%>
<%
    // Deklarasi dan inisialisasi DAO (HARUS di awal sebelum HTML)
    BukuDAO buku = new BukuDAO();
    SiswaDAO siswa = new SiswaDAO();
    RiwayatDAO pinjam = new RiwayatDAO();
    
    // Ambil data statistik (untuk menghindari error di tengah HTML)
    int totalBuku = 0;
    int totalSiswa = 0;
    int totalDipinjam = 0;
    
    try {
        totalBuku = buku.totalBuku();
    } catch(Exception e) {
        totalBuku = 0;
    }
    
    try {
        totalSiswa = siswa.totalSiswa();
    } catch(Exception e) {
        totalSiswa = 0;
    }
    
    try {
        totalDipinjam = pinjam.totalDipinjam();
    } catch(Exception e) {
        totalDipinjam = 0;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin | Perpustakaan Digital</title>
    
    <!-- Bootstrap 5 CSS + Icons + Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    
    <style>
        /* RESET & GLOBAL MODERN */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #f0f2f8;
            overflow-x: hidden;
        }

        /* SIDEBAR MODERN */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100%;
            width: 280px;
            background: linear-gradient(145deg, #1e293b 0%, #0f172a 100%);
            color: #e2e8f0;
            padding: 2rem 1rem;
            transition: all 0.3s ease;
            z-index: 1050;
            box-shadow: 8px 0 25px rgba(0, 0, 0, 0.1);
            overflow-y: auto;
        }

        .sidebar h3 {
            font-weight: 700;
            font-size: 1.6rem;
            background: linear-gradient(135deg, #fff, #94a3b8);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 2rem;
            padding-bottom: 0.75rem;
            border-bottom: 2px solid rgba(255,255,255,0.2);
            text-align: center;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 20px;
            margin: 8px 0;
            color: #cbd5e1;
            text-decoration: none;
            font-weight: 500;
            border-radius: 16px;
            transition: all 0.25s;
            font-size: 0.95rem;
        }

        .sidebar a i {
            font-size: 1.25rem;
            width: 28px;
            text-align: center;
        }

        .sidebar a:hover {
            background: rgba(255,255,255,0.12);
            color: white;
            transform: translateX(6px);
        }

        .sidebar a[href="dashboard.jsp"] {
            background: rgba(59,130,246,0.25);
            color: white;
            border-left: 4px solid #3b82f6;
        }

        /* MAIN CONTENT */
        .main {
            margin-left: 280px;
            padding: 2rem 2rem 2rem 2rem;
            transition: all 0.3s;
        }

        /* Card Modern */
        .card-box {
            background: #ffffff;
            border-radius: 28px;
            padding: 1.6rem 1.8rem;
            box-shadow: 0 10px 20px -5px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s, box-shadow 0.2s;
            height: 100%;
            border: 1px solid rgba(0,0,0,0.03);
        }

        .card-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 30px -12px rgba(0, 0, 0, 0.12);
        }

        .dashboard-header {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border-radius: 32px;
            padding: 1.8rem 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 6px 14px rgba(0,0,0,0.02);
        }

        .dashboard-header h2 {
            font-weight: 700;
            font-size: 1.9rem;
            color: #0f172a;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .dashboard-header h2 i {
            color: #3b82f6;
            font-size: 2rem;
        }

        #jam {
            font-family: monospace;
            font-weight: 500;
            background: #eef2ff;
            display: inline-block;
            padding: 6px 14px;
            border-radius: 40px;
            font-size: 0.9rem;
            color: #1e40af;
        }

        .welcome-badge {
            background: #eef2ff;
            padding: 0.5rem 1.2rem;
            border-radius: 60px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
            color: #1e3a8a;
        }

        .stat-icon {
            width: 55px;
            height: 55px;
            background: rgba(59,130,246,0.12);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            color: #3b82f6;
        }

        .stat-info h5 {
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            color: #64748b;
            margin-bottom: 8px;
        }

        .stat-info h2 {
            font-size: 2.5rem;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
            line-height: 1.2;
        }

        hr {
            opacity: 0.3;
            margin: 1rem 0;
        }

        @media (max-width: 992px) {
            .sidebar {
                width: 100px;
                padding: 1rem 0.5rem;
            }
            .sidebar h3 {
                font-size: 1rem;
            }
            .sidebar a span {
                display: none;
            }
            .sidebar a i {
                margin: 0 auto;
                font-size: 1.6rem;
            }
            .sidebar a {
                justify-content: center;
                padding: 12px 0;
            }
            .main {
                margin-left: 100px;
            }
        }

        @media (max-width: 768px) {
            .main {
                padding: 1rem;
                margin-left: 100px;
            }
            .stat-info h2 {
                font-size: 1.8rem;
            }
        }

        ::-webkit-scrollbar {
            width: 6px;
        }
        ::-webkit-scrollbar-track {
            background: #e2e8f0;
            border-radius: 10px;
        }
        ::-webkit-scrollbar-thumb {
            background: #94a3b8;
            border-radius: 10px;
        }
        
        .btn-soft {
            background: #f1f5f9;
            border-radius: 40px;
            padding: 6px 14px;
            font-size: 0.8rem;
        }
    </style>
    
    <script>
        // Fungsi jam realtime
        function updateClock() {
            const now = new Date();
            const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit', second: '2-digit' };
            const formatted = now.toLocaleDateString('id-ID', options);
            const jamElement = document.getElementById('jam');
            if (jamElement) jamElement.innerHTML = '<i class="bi bi-clock-history"></i> ' + formatted;
        }
        setInterval(updateClock, 1000);
        window.onload = updateClock;
    </script>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h3><i class="bi bi-journal-bookmark-fill"></i> PUSTAKA</h3>
    <a href="dashboard.jsp"><i class="bi bi-speedometer2"></i> <span>Dashboard</span></a>
    <a href="tambahBuku.jsp"><i class="bi bi-plus-circle"></i> <span>Tambah Buku</span></a>
    <a href="dataBuku.jsp"><i class="bi bi-book"></i> <span>Data Buku</span></a>
    <a href="tambahSiswa.jsp"><i class="bi bi-person-add"></i> <span>Tambah Siswa</span></a>
    <a href="dataSiswa.jsp"><i class="bi bi-people"></i> <span>Data Siswa</span></a>
    <a href="peminjaman.jsp"><i class="bi bi-hand-index-thumb"></i> <span>Peminjaman</span></a>
    <a href="riwayat.jsp"><i class="bi bi-clock-history"></i> <span>Riwayat</span></a>
    <a href="../LogoutServlet"><i class="bi bi-box-arrow-right"></i> <span>Logout</span></a>
</div>

<div class="main">
    <!-- Header -->
    <div class="dashboard-header">
        <div class="d-flex flex-wrap justify-content-between align-items-center">
            <div>
                <h2><i class="bi bi-graph-up"></i> Dashboard Admin</h2>
                <div class="mt-2">
                    <span class="welcome-badge">
                        <i class="bi bi-person-circle"></i> 
                        Selamat datang, <strong><%= session.getAttribute("login") %></strong>
                    </span>
                </div>
            </div>
            <div class="mt-2 mt-sm-0">
                <div id="jam" class="btn-soft"><i class="bi bi-calendar-week"></i> Memuat jam...</div>
            </div>
        </div>
        <hr class="my-3">
        <div class="text-muted small">
            <i class="bi bi-info-circle-fill"></i> Kelola perpustakaan dengan mudah  buku, siswa, peminjaman dalam satu platform.
        </div>
    </div>

    <!-- 3 Statistik Utama (menggunakan variabel yang sudah diinisialisasi) -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card-box stat-card d-flex align-items-center justify-content-between">
                <div class="stat-info">
                    <h5><i class="bi bi-stack"></i> TOTAL BUKU</h5>
                    <h2><%= totalBuku %></h2>
                    <small class="text-success mt-2 d-inline-block"><i class="bi bi-arrow-up-short"></i> koleksi tersedia</small>
                </div>
                <div class="stat-icon">
                    <i class="bi bi-book-half"></i>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card-box stat-card d-flex align-items-center justify-content-between">
                <div class="stat-info">
                    <h5><i class="bi bi-people"></i> TOTAL SISWA</h5>
                    <h2><%= totalSiswa %></h2>
                    <small class="text-info"><i class="bi bi-person-check"></i> anggota aktif</small>
                </div>
                <div class="stat-icon">
                    <i class="bi bi-person-badge"></i>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card-box stat-card d-flex align-items-center justify-content-between">
                <div class="stat-info">
                    <h5><i class="bi bi-journal-arrow-down"></i> BUKU DIPINJAM</h5>
                    <h2><%= totalDipinjam %></h2>
                    <small class="text-warning"><i class="bi bi-hourglass-split"></i> sedang dipinjam</small>
                </div>
                <div class="stat-icon">
                    <i class="bi bi-journal-check"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Aksi Cepat -->
    <div class="row mt-2">
        <div class="col-12">
            <div class="card-box" style="background: linear-gradient(115deg, #ffffff 0%, #f9fafc 100%);">
                <div class="d-flex align-items-center gap-3 flex-wrap justify-content-between">
                    <div>
                        <h5 class="fw-semibold"><i class="bi bi-megaphone"></i> Aksi Cepat</h5>
                        <p class="text-muted mb-0 small">Manajemen perpustakaan lebih praktis</p>
                    </div>
                    <div class="d-flex gap-2">
                        <a href="tambahBuku.jsp" class="btn btn-sm btn-primary rounded-pill px-3"><i class="bi bi-plus-lg"></i> Buku Baru</a>
                        <a href="tambahSiswa.jsp" class="btn btn-sm btn-outline-secondary rounded-pill px-3"><i class="bi bi-person-plus"></i> Siswa Baru</a>
                        <a href="peminjaman.jsp" class="btn btn-sm btn-outline-info rounded-pill px-3"><i class="bi bi-arrow-left-right"></i> Transaksi</a>
                    </div>
                </div>
                <hr class="my-3">
                <div class="row text-center text-md-start">
                    <div class="col-md-4">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-check2-circle text-success fs-4"></i>
                            <span class="small">Sistem peminjaman terintegrasi</span>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-bar-chart-steps text-primary fs-4"></i>
                            <span class="small">Pantau statistik harian</span>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-shield-lock text-danger fs-4"></i>
                            <span class="small">Aman & terenkripsi</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="mt-5 text-center">
        <small><i class="bi bi-building"></i> Perpustakaan Digital &nbsp;|&nbsp; <i class="bi bi-calendar"></i> 2026 &nbsp;|&nbsp; Dashboard Modern</small>
    </footer>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>