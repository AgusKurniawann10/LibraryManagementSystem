<%@include file="session.jsp"%>

<%@page import="java.util.List"%>
<%@page import="dao.RiwayatDAO"%>
<%@page import="model.Peminjaman"%>

<%
    RiwayatDAO dao =
    new RiwayatDAO();

    List<Peminjaman> list =
    dao.getAllPeminjaman();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Riwayat Peminjaman</title>

<link rel="stylesheet"
href="../css/style.css">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>
<body>

<div class="container mt-5">

<div class="card-box">

<h2>Riwayat Peminjaman</h2>

<table class="table table-bordered">

<thead>

<tr>

<th>ID</th>
<th>Buku</th>
<th>Siswa</th>
<th>Tanggal Pinjam</th>
<th>Tanggal Kembali</th>
<th>Status</th>
<th>Aksi</th>

</tr>

</thead>

<tbody>

<%
for(Peminjaman p : list){
%>

<tr>

<td><%=p.getIdPinjam()%></td>
<td><%=p.getJudulBuku()%></td>
<td><%=p.getNamaSiswa()%></td>
<td><%=p.getTanggalPinjam()%></td>
<td><%=p.getTanggalKembali()%></td>
<td><%=p.getStatus()%></td>

<td>

<%
if(p.getStatus().equals("Dipinjam")){
%>

<a href="../KembalikanBukuServlet?id=<%=p.getIdPinjam()%>"
class="btn btn-success btn-sm">

Kembalikan

</a>

<%
}
%>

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