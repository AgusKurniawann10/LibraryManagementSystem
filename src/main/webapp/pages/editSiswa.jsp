<%@include file="session.jsp"%>

<%@page import="dao.SiswaDAO"%>
<%@page import="model.Siswa"%>

<%
    int id =
    Integer.parseInt(request.getParameter("id"));

    SiswaDAO dao =
    new SiswaDAO();

    Siswa s =
    dao.getById(id);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Siswa</title>

<link rel="stylesheet"
href="../css/style.css">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body>

<div class="container mt-5">

<div class="card-box">

<h2>Edit Siswa</h2>

<form action="../EditSiswaServlet"
method="post">

<input type="hidden"
name="id"
value="<%=s.getIdSiswa()%>">

<div class="mb-3">

<label>NIS</label>

<input type="text"
name="nis"
value="<%=s.getNis()%>"
class="form-control">

</div>

<div class="mb-3">

<label>Nama</label>

<input type="text"
name="nama"
value="<%=s.getNama()%>"
class="form-control">

</div>

<div class="mb-3">

<label>Kelas</label>

<input type="text"
name="kelas"
value="<%=s.getKelas()%>"
class="form-control">

</div>

<div class="mb-3">

<label>Jurusan</label>

<input type="text"
name="jurusan"
value="<%=s.getJurusan()%>"
class="form-control">

</div>

<button type="submit"
class="btn btn-primary">

Update

</button>

</form>
<a href="dataSiswa.jsp"
class="btn btn-secondary mt-3">

Kembali

</a>
</div>

</div>

</body>
</html>