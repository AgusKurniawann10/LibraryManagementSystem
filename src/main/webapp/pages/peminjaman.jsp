<%@include file="session.jsp"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Peminjaman Buku</title>

<link rel="stylesheet"
href="../css/style.css">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body>

<div class="container mt-5">

<div class="card-box">

<h2>Peminjaman Buku</h2>

<div class="alert alert-info">

Gunakan ID Buku dari menu Data Buku
dan gunakan NIS siswa untuk peminjaman.

</div>

<form action="../PinjamBukuServlet"
method="post">

<div class="mb-3">

<label>ID Buku</label>

<input type="number"
name="id_buku"
class="form-control">

</div>

<div class="mb-3">

<label>NIS Siswa</label>

<input type="text"
name="nis"
class="form-control"
placeholder="Masukkan NIS siswa">

</div>

<button type="submit"
class="btn btn-primary">

Pinjam Buku

</button>

</form>

<a href="dashboard.jsp"
class="btn btn-secondary mt-3">

Kembali ke Dashboard

</a>

</div>

</div>

</body>
</html>