package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.BukuDAO;
import model.Buku;

@WebServlet("/EditBukuServlet")
public class EditBukuServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Buku b = new Buku();

        b.setId(
        Integer.parseInt(
        request.getParameter("id")));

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

        b.setCover(
        request.getParameter("cover"));

        b.setKetersediaan(
        Integer.parseInt(
        request.getParameter("ketersediaan")));

        b.setTahun(
        Integer.parseInt(
        request.getParameter("tahun")));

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
        request.getParameter("infoDetailSpesifik"));

        b.setPernyataan(
        request.getParameter("pernyataan"));

        b.setTanggungJawab(
        request.getParameter("tanggungJawab"));

        b.setCopies(
        request.getParameter("copies"));

        b.setVersiLain(
        request.getParameter("versiLain"));

        b.setLampiranBerkas(
        request.getParameter("lampiranBerkas"));

        BukuDAO dao = new BukuDAO();

        dao.updateBuku(b);

        response.sendRedirect(
        "pages/dataBuku.jsp");
    }
}