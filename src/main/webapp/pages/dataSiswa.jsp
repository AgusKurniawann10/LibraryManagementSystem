<%@include file="session.jsp"%>

<%@page import="java.util.List"%>
<%@page import="dao.SiswaDAO"%>
<%@page import="model.Siswa"%>

<%
    SiswaDAO dao =
    new SiswaDAO();

    List<Siswa> list =
    dao.getAllSiswa();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Data Siswa</title>

<link rel="stylesheet"
href="../css/style.css">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<script src="../js/script.js"></script>

</head>
<body>

<div class="container mt-5">

<div class="card-box">

<h2>Data Siswa</h2>

<table class="table table-bordered">

<thead>

<tr>

<th>NIS</th>
<th>Nama</th>
<th>Kelas</th>
<th>Jurusan</th>
<th>Aksi</th>

</tr>

</thead>

<tbody>

<%
for(Siswa s : list){
%>

<tr>

<td><%=s.getNis()%></td>
<td><%=s.getNama()%></td>
<td><%=s.getKelas()%></td>
<td><%=s.getJurusan()%></td>

<td>

<a href="editSiswa.jsp?id=<%=s.getIdSiswa()%>"
class="btn btn-warning btn-sm">
Edit
</a>

<a href="../HapusSiswaServlet?id=<%=s.getIdSiswa()%>"
class="btn btn-danger btn-sm"
onclick="return konfirmasiHapus()">
Hapus
</a>

</td>

</tr>

<%
}
%>

</tbody>

</table>
<a href="dashboard.jsp"
class="btn btn-secondary">

Kembali ke Dashboard

</a>
</div>

</div>

</body>
</html>