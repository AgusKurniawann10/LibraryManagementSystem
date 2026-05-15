<%@include file="session.jsp"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Tambah Siswa</title>

<link rel="stylesheet"
href="../css/style.css">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body>

<div class="container mt-5">

<div class="card-box">

<h2>Tambah Siswa</h2>

<form action="../TambahSiswaServlet"
method="post">

<div class="mb-3">

<label>NIS</label>

<input type="text"
name="nis"
class="form-control">

</div>

<div class="mb-3">

<label>Nama Siswa</label>

<input type="text"
name="nama"
class="form-control">

</div>

<div class="mb-3">

<label>Kelas</label>

<input type="text"
name="kelas"
class="form-control">

</div>

<div class="mb-3">

<label>Jurusan</label>

<input type="text"
name="jurusan"
class="form-control">

</div>

<button type="submit"
class="btn btn-primary">

Simpan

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