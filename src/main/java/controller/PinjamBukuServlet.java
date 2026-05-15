package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.PeminjamanDAO;
import koneksi.Koneksi;

@WebServlet("/PinjamBukuServlet")
public class PinjamBukuServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // ambil id buku
            int idBuku =
            Integer.parseInt(
            request.getParameter("id_buku"));

            // ambil NIS
            String nis =
            request.getParameter("nis");

            int idSiswa = 0;

            Connection conn =
            Koneksi.getKoneksi();

            // cari siswa berdasarkan NIS
            String sqlCari =
            "SELECT id_siswa FROM siswa WHERE nis=?";

            PreparedStatement ps =
            conn.prepareStatement(sqlCari);

            ps.setString(1, nis);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                idSiswa =
                rs.getInt("id_siswa");

            } else {

                response.getWriter().println(
                "Siswa dengan NIS tersebut tidak ditemukan");

                return;
            }

            // simpan peminjaman
            PeminjamanDAO dao =
            new PeminjamanDAO();

            dao.pinjamBuku(idBuku, idSiswa);

            response.sendRedirect(
            "pages/riwayat.jsp");

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(
            "ERROR : " + e.getMessage());
        }
    }
}