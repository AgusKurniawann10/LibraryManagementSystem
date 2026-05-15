<%@page import="java.util.List"%>
<%@page import="dao.BukuDAO"%>
<%@page import="model.Buku"%>

<%

BukuDAO dao =
new BukuDAO();

List<Buku> list =
dao.getAllBuku();

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Data Buku</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    background:#f1f5f9;

    padding:40px;
}

.container{

    max-width:1400px;

    margin:auto;
}

.card{

    background:white;

    padding:30px;

    border-radius:20px;

    box-shadow:
    0 10px 30px
    rgba(0,0,0,0.08);
}

.topbar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:25px;
}

.topbar h2{

    color:#0f172a;

    font-size:32px;
}

.actions a{

    text-decoration:none;

    padding:12px 18px;

    border-radius:10px;

    color:white;

    margin-left:10px;

    font-weight:600;
}

.dashboard{
    background:#334155;
}

.add{
    background:#2563eb;
}

table{

    width:100%;

    border-collapse:collapse;
}

table th{

    background:#0f172a;

    color:white;

    padding:15px;
}

table td{

    padding:15px;

    border-bottom:1px solid #e2e8f0;

    text-align:center;
}

.book-cover{

    width:80px;

    border-radius:8px;
}

.btn{

    text-decoration:none;

    padding:8px 12px;

    border-radius:8px;

    color:white;

    font-size:13px;

    font-weight:600;
}

.detail{
    background:#0ea5e9;
}

.edit{
    background:#f59e0b;
}

.delete{
    background:#ef4444;
}

tr:hover{

    background:#f8fafc;
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<div class="topbar">

<h2>Data Buku</h2>

<div class="actions">

<a href="dashboard.jsp"
class="dashboard">

Dashboard

</a>

<a href="tambahBuku.jsp"
class="add">

Tambah Buku

</a>

</div>

</div>

<table>

<tr>

<th>ID</th>
<th>Cover</th>
<th>Title</th>
<th>Author</th>
<th>ISBN</th>
<th>Stok</th>
<th>Aksi</th>

</tr>

<%

for(Buku b : list){

%>

<tr>

<td>
<%=b.getId()%>
</td>

<td>

<img
src="../uploads/<%=b.getCover()%>"
class="book-cover">

</td>

<td>
<%=b.getTitle()%>
</td>

<td>
<%=b.getAuthor()%>
</td>

<td>
<%=b.getIsbn()%>
</td>

<td>
<%=b.getKetersediaan()%>
</td>

<td>

<a href="detailBuku.jsp?id=<%=b.getId()%>"
class="btn detail">

Detail

</a>

<a href="editBuku.jsp?id=<%=b.getId()%>"
class="btn edit">

Edit

</a>

<a href="../HapusBukuServlet?id=<%=b.getId()%>"
class="btn delete"
onclick="return confirm('Hapus buku?')">

Hapus

</a>

</td>

</tr>

<%

}

%>

</table>

</div>

</div>

</body>
</html>