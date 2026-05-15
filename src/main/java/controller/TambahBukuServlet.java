package controller;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import dao.BukuDAO;
import model.Buku;

@WebServlet("/TambahBukuServlet")

@MultipartConfig(
fileSizeThreshold = 1024 * 1024 * 2,
maxFileSize = 1024 * 1024 * 10,
maxRequestSize = 1024 * 1024 * 50
)

public class TambahBukuServlet
extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Buku b = new Buku();

        String uploadPath =
        getServletContext()
        .getRealPath("")
        + File.separator
        + "uploads";

        File uploadDir =
        new File(uploadPath);

        if(!uploadDir.exists()){

            uploadDir.mkdir();
        }

        Part filePart =
        request.getPart("cover");

        String fileName =
        filePart.getSubmittedFileName();

        filePart.write(
        uploadPath
        + File.separator
        + fileName);

        b.setCover(fileName);

        String stokStr =
        request.getParameter(
        "ketersediaan");

        String tahunStr =
        request.getParameter(
        "tahun");

        int stok = 0;
        int tahun = 0;

        if(stokStr != null &&
        !stokStr.equals("")){

            stok =
            Integer.parseInt(stokStr);
        }

        if(tahunStr != null &&
        !tahunStr.equals("")){

            tahun =
            Integer.parseInt(tahunStr);
        }

        b.setKetersediaan(stok);

        b.setTahun(tahun);

        b.setTitle(
        request.getParameter("title"));

        b.setAuthor(
        request.getParameter("author"));

        b.setCoAuthor(
        request.getParameter("coAuthor"));

        b.setEdition(
        request.getParameter("edition"));

        b.setIsbn(
        request.getParameter("isbn"));

        b.setTipe(
        request.getParameter("tipe"));

        b.setBahasa(
        request.getParameter("bahasa"));

        b.setSeri(
        request.getParameter("seri"));

        b.setNoPanggil(
        request.getParameter("noPanggil"));

        b.setType(
        request.getParameter("type"));

        b.setDeskripsi(
        request.getParameter("deskripsi"));

        b.setPenerbit(
        request.getParameter("penerbit"));

        b.setKlasifikasi(
        request.getParameter("klasifikasi"));

        b.setTipeIsi(
        request.getParameter("tipeIsi"));

        b.setTipeMedia(
        request.getParameter("tipeMedia"));

        b.setTipePembawa(
        request.getParameter("tipePembawa"));

        b.setSubjek(
        request.getParameter("subjek"));

        b.setInfoDetailSpesifik(
        request.getParameter(
        "infoDetailSpesifik"));

        b.setPernyataan(
        request.getParameter(
        "pernyataan"));

        b.setTanggungJawab(
        request.getParameter(
        "tanggungJawab"));

        b.setCopies(
        request.getParameter(
        "copies"));

        b.setVersiLain(
        request.getParameter(
        "versiLain"));

        b.setLampiranBerkas(
        request.getParameter(
        "lampiranBerkas"));

        BukuDAO dao =
        new BukuDAO();

        dao.tambahBuku(b);

        response.sendRedirect(
        "pages/dataBuku.jsp");
    }
}