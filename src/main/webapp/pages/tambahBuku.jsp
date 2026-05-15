<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Tambah Buku</title>

<link href=
"https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    background:
    linear-gradient(
    135deg,
    #0f172a,
    #1e293b);

    min-height:100vh;

    padding:40px;
}

.container{

    max-width:1300px;

    margin:auto;
}

.card{

    background:white;

    border-radius:24px;

    padding:35px;

    box-shadow:
    0 10px 40px
    rgba(0,0,0,0.2);
}

.header{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:30px;
}

.header h2{

    font-size:34px;

    color:#0f172a;
}

.btn-back{

    text-decoration:none;

    background:#334155;

    color:white;

    padding:12px 20px;

    border-radius:12px;
}

.section-title{

    margin-top:30px;

    margin-bottom:20px;

    font-size:22px;

    font-weight:700;

    color:#1e293b;
}

.form-grid{

    display:grid;

    grid-template-columns:
    repeat(2,1fr);

    gap:20px;
}

.form-group{

    display:flex;

    flex-direction:column;
}

.full{

    grid-column:1/3;
}

label{

    margin-bottom:8px;

    font-weight:600;

    color:#334155;
}

input,
textarea{

    padding:14px;

    border-radius:12px;

    border:1px solid #cbd5e1;

    outline:none;

    font-size:14px;
}

textarea{

    resize:vertical;
}

.cover-preview{

    width:220px;

    margin-top:15px;

    border-radius:12px;

    border:3px solid #e2e8f0;
}

.btn-submit{

    width:100%;

    margin-top:35px;

    padding:16px;

    border:none;

    border-radius:14px;

    background:
    linear-gradient(
    135deg,
    #2563eb,
    #1d4ed8);

    color:white;

    font-size:17px;

    font-weight:600;

    cursor:pointer;
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<div class="header">

<h2>Tambah Buku</h2>

<a href="dashboard.jsp"
class="btn-back">

Dashboard

</a>

</div>

<form
action="../TambahBukuServlet"
method="post"
enctype="multipart/form-data">

<div class="section-title">
Informasi Utama
</div>

<div class="form-grid">

<div class="form-group">

<label>Title</label>

<input
type="text"
name="title"
required>

</div>

<div class="form-group">

<label>Author</label>

<input
type="text"
name="author">

</div>

<div class="form-group">

<label>ISBN</label>

<input
type="text"
name="isbn">

</div>

<div class="form-group">

<label>Tahun</label>

<input
type="number"
name="tahun"
required>

</div>

<div class="form-group">

<label>Ketersediaan</label>

<input
type="number"
name="ketersediaan"
required>

</div>

<div class="form-group">

<label>Bahasa</label>

<input
type="text"
name="bahasa">

</div>

<div class="form-group full">

<label>Upload Cover</label>

<input
type="file"
name="cover"
accept="image/*"
id="coverInput"
onchange="previewImage(event)"
required>

<img
id="preview"
class="cover-preview"
src="https://placehold.co/220x300">

</div>

<div class="form-group full">

<label>Deskripsi</label>

<textarea
name="deskripsi"
rows="5"></textarea>

</div>


</div>

<button
type="submit"
class="btn-submit">

Simpan Buku

</button>

</form>

</div>

</div>

<script>

function previewImage(event){

    let preview =
    document.getElementById(
    "preview");

    preview.src =
    URL.createObjectURL(
    event.target.files[0]);
}

</script>

</body>
</html>