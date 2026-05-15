<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="koneksi.Koneksi"%>

<%

int id = Integer.parseInt(request.getParameter("id"));

Connection conn = Koneksi.getKoneksi();

String sql = "SELECT * FROM buku WHERE id=?";

PreparedStatement ps = conn.prepareStatement(sql);

ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

if(!rs.next()){
    out.println("Data buku tidak ditemukan");
    return;
}

String cover = rs.getString("cover");

if(cover == null || cover.trim().equals("")){
    cover = "../uploads/default-book.png";
}

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Buku</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI', sans-serif;
}

body{
    background:#f1f5f9;
    padding:30px;
}

.container{
    max-width:1300px;
    margin:auto;
    background:white;
    padding:35px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
}

.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:30px;
    flex-wrap:wrap;
}

.header h2{
    color:#0f172a;
    font-size:30px;
}

.btn-back{
    text-decoration:none;
    background:#2563eb;
    color:white;
    padding:12px 18px;
    border-radius:10px;
    font-weight:bold;
    transition:0.3s;
}

.btn-back:hover{
    background:#1d4ed8;
}

.form-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:22px;
}

.form-group{
    display:flex;
    flex-direction:column;
}

.full-width{
    grid-column:1 / 3;
}

label{
    margin-bottom:8px;
    font-weight:600;
    color:#334155;
}

input,
textarea{
    padding:14px;
    border:1px solid #cbd5e1;
    border-radius:12px;
    background:#f8fafc;
    font-size:14px;
    transition:0.2s;
}

input:focus,
textarea:focus{
    outline:none;
    border-color:#2563eb;
    background:white;
}

textarea{
    resize:vertical;
}

.cover-box{
    display:flex;
    gap:20px;
    align-items:flex-start;
    flex-wrap:wrap;
}

.cover-preview{
    width:180px;
    height:250px;
    object-fit:cover;
    border-radius:15px;
    border:2px solid #e2e8f0;
    background:#fff;
}

.upload-box{
    flex:1;
}

.upload-info{
    margin-top:10px;
    color:#64748b;
    font-size:13px;
}

.btn-save{
    grid-column:1 / 3;
    padding:16px;
    background:#10b981;
    color:white;
    border:none;
    border-radius:14px;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.btn-save:hover{
    background:#059669;
}

.section-title{
    margin-top:10px;
    margin-bottom:5px;
    color:#0f172a;
    font-size:20px;
    font-weight:bold;
}

@media(max-width:900px){

    .form-grid{
        grid-template-columns:1fr;
    }

    .full-width,
    .btn-save{
        grid-column:auto;
    }

}

</style>

</head>

<body>

<div class="container">

    <div class="header">

        <h2>Edit Data Buku</h2>

        <a href="dataBuku.jsp" class="btn-back">
            ← Kembali ke Data Buku
        </a>

    </div>

    <form
        action="../EditBukuServlet"
        method="post"
        enctype="multipart/form-data">

        <input
            type="hidden"
            name="id"
            value="<%=rs.getInt("id")%>">

        <div class="form-grid">

            <!-- COVER -->
            <div class="form-group full-width">

                <div class="section-title">
                    Cover Buku
                </div>

                <div class="cover-box">

                    <img
                        id="coverPreview"
                        class="cover-preview"
                        src="<%=cover%>">

                    <div class="upload-box">

                        <label>Upload Cover Baru</label>

                        <input
                            type="file"
                            name="coverFile"
                            id="coverFile"
                            accept="image/*">

                        <div class="upload-info">
                            Format: JPG, PNG, JPEG
                        </div>

                        <br>

                        <label>Atau Gunakan URL Cover</label>

                        <input
                            type="text"
                            name="cover"
                            id="coverInput"
                            value="<%=cover%>"
                            placeholder="https://example.com/cover.jpg">

                    </div>

                </div>

            </div>

            <!-- BASIC -->

            <div class="form-group">
                <label>Title</label>

                <input
                    type="text"
                    name="title"
                    value="<%=rs.getString("title")%>"
                    required>
            </div>

            <div class="form-group">
                <label>Author</label>

                <input
                    type="text"
                    name="author"
                    value="<%=rs.getString("author")%>">
            </div>

            <div class="form-group">
                <label>Co Author</label>

                <input
                    type="text"
                    name="coAuthor"
                    value="<%=rs.getString("coAuthor")%>">
            </div>

            <div class="form-group">
                <label>Edition</label>

                <input
                    type="text"
                    name="edition"
                    value="<%=rs.getString("edition")%>">
            </div>

            <div class="form-group">
                <label>ISBN</label>

                <input
                    type="text"
                    name="isbn"
                    value="<%=rs.getString("isbn")%>">
            </div>

            <div class="form-group">
                <label>Ketersediaan</label>

                <input
                    type="number"
                    name="ketersediaan"
                    value="<%=rs.getInt("ketersediaan")%>">
            </div>

            <div class="form-group">
                <label>Tahun</label>

                <input
                    type="number"
                    name="tahun"
                    value="<%=rs.getInt("tahun")%>">
            </div>

            <div class="form-group">
                <label>Tipe</label>

                <input
                    type="text"
                    name="tipe"
                    value="<%=rs.getString("tipe")%>">
            </div>

            <div class="form-group">
                <label>Bahasa</label>

                <input
                    type="text"
                    name="bahasa"
                    value="<%=rs.getString("bahasa")%>">
            </div>

            <div class="form-group">
                <label>Seri</label>

                <input
                    type="text"
                    name="seri"
                    value="<%=rs.getString("seri")%>">
            </div>

            <div class="form-group">
                <label>No Panggil</label>

                <input
                    type="text"
                    name="noPanggil"
                    value="<%=rs.getString("noPanggil")%>">
            </div>

            <div class="form-group">
                <label>Type</label>

                <input
                    type="text"
                    name="type"
                    value="<%=rs.getString("type")%>">
            </div>

            <div class="form-group">
                <label>Penerbit</label>

                <input
                    type="text"
                    name="penerbit"
                    value="<%=rs.getString("penerbit")%>">
            </div>

            <div class="form-group">
                <label>Klasifikasi</label>

                <input
                    type="text"
                    name="klasifikasi"
                    value="<%=rs.getString("klasifikasi")%>">
            </div>

            <div class="form-group">
                <label>Tipe Isi</label>

                <input
                    type="text"
                    name="tipeIsi"
                    value="<%=rs.getString("tipeIsi")%>">
            </div>

            <div class="form-group">
                <label>Tipe Media</label>

                <input
                    type="text"
                    name="tipeMedia"
                    value="<%=rs.getString("tipeMedia")%>">
            </div>

            <div class="form-group">
                <label>Tipe Pembawa</label>

                <input
                    type="text"
                    name="tipePembawa"
                    value="<%=rs.getString("tipePembawa")%>">
            </div>

            <div class="form-group">
                <label>Subjek</label>

                <input
                    type="text"
                    name="subjek"
                    value="<%=rs.getString("subjek")%>">
            </div>

            <div class="form-group">
                <label>Tanggung Jawab</label>

                <input
                    type="text"
                    name="tanggungJawab"
                    value="<%=rs.getString("tanggungJawab")%>">
            </div>

            <div class="form-group">
                <label>Versi Lain</label>

                <input
                    type="text"
                    name="versiLain"
                    value="<%=rs.getString("versiLain")%>">
            </div>

            <div class="form-group">
                <label>Lampiran Berkas</label>

                <input
                    type="text"
                    name="lampiranBerkas"
                    value="<%=rs.getString("lampiranBerkas")%>">
            </div>

            <!-- TEXTAREA -->

            <div class="form-group full-width">

                <label>Deskripsi</label>

                <textarea
                    name="deskripsi"
                    rows="4"><%=rs.getString("deskripsi")%></textarea>

            </div>

            <div class="form-group full-width">

                <label>Info Detail Spesifik</label>

                <textarea
                    name="infoDetailSpesifik"
                    rows="4"><%=rs.getString("infoDetailSpesifik")%></textarea>

            </div>

            <div class="form-group full-width">

                <label>Pernyataan</label>

                <textarea
                    name="pernyataan"
                    rows="4"><%=rs.getString("pernyataan")%></textarea>

            </div>

            <div class="form-group full-width">

                <label>Copies (JSON)</label>

                <textarea
                    name="copies"
                    rows="6"><%=rs.getString("copies")%></textarea>

            </div>

            <button
                type="submit"
                class="btn-save">

                Update Buku

            </button>

        </div>

    </form>

</div>

<script>

const coverInput =
document.getElementById("coverInput");

const coverPreview =
document.getElementById("coverPreview");

const coverFile =
document.getElementById("coverFile");

coverInput.addEventListener("input", function(){

    if(this.value.trim() !== ""){
        coverPreview.src = this.value;
    }

});

coverFile.addEventListener("change", function(){

    const file = this.files[0];

    if(file){

        const reader = new FileReader();

        reader.onload = function(e){

            coverPreview.src = e.target.result;

        }

        reader.readAsDataURL(file);

    }

});

</script>

</body>
</html>