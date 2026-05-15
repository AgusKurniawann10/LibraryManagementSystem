<%@page import="java.sql.*"%>
<%@page import="koneksi.Koneksi"%>

<%

int id =
Integer.parseInt(
request.getParameter("id"));

Connection conn =
Koneksi.getKoneksi();

String sql =
"SELECT * FROM buku WHERE id=?";

PreparedStatement ps =
conn.prepareStatement(sql);

ps.setInt(1, id);

ResultSet rs =
ps.executeQuery();

rs.next();

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Detail Buku</title>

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

    max-width:1200px;

    margin:auto;
}

.card{

    background:white;

    border-radius:24px;

    padding:35px;

    box-shadow:
    0 10px 30px
    rgba(0,0,0,0.08);
}

.topbar{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:30px;
}

.topbar h2{

    font-size:32px;

    color:#0f172a;
}

.btn-back{

    background:#334155;

    color:white;

    text-decoration:none;

    padding:12px 18px;

    border-radius:10px;
}

.layout{

    display:grid;

    grid-template-columns:
    300px 1fr;

    gap:40px;
}

.cover{

    width:100%;

    border-radius:18px;

    box-shadow:
    0 10px 25px
    rgba(0,0,0,0.2);
}

.info-table{

    width:100%;
}

.info-table td{

    padding:14px;

    border-bottom:1px solid #e2e8f0;

    vertical-align:top;
}

.info-table td:first-child{

    width:220px;

    font-weight:600;

    color:#334155;
}

pre{

    white-space:pre-wrap;

    background:#f8fafc;

    padding:15px;

    border-radius:10px;
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<div class="topbar">

<h2>Detail Buku</h2>

<a href="dataBuku.jsp"
class="btn-back">

Kembali

</a>

</div>

<div class="layout">

<div>

<img
src="../uploads/<%=rs.getString("cover")%>"
class="cover">

</div>

<div>

<table class="info-table">

<tr>
<td>Title</td>
<td><%=rs.getString("title")%></td>
</tr>

<tr>
<td>Author</td>
<td><%=rs.getString("author")%></td>
</tr>

<tr>
<td>ISBN</td>
<td><%=rs.getString("isbn")%></td>
</tr>

<tr>
<td>Tahun</td>
<td><%=rs.getInt("tahun")%></td>
</tr>

<tr>
<td>Ketersediaan</td>
<td><%=rs.getInt("ketersediaan")%></td>
</tr>

<tr>
<td>Bahasa</td>
<td><%=rs.getString("bahasa")%></td>
</tr>

<tr>
<td>Deskripsi</td>
<td><%=rs.getString("deskripsi")%></td>
</tr>

<tr>
<td>Copies</td>

<td>

<pre>
<%=rs.getString("copies")%>
</pre>

</td>

</tr>

</table>

</div>

</div>

</div>

</div>

</body>
</html>