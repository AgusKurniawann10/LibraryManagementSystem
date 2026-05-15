package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.SiswaDAO;
import model.Siswa;

@WebServlet("/EditSiswaServlet")
public class EditSiswaServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Siswa s =
        new Siswa();

        s.setIdSiswa(
        Integer.parseInt(request.getParameter("id")));

        s.setNis(
        request.getParameter("nis"));

        s.setNama(
        request.getParameter("nama"));

        s.setKelas(
        request.getParameter("kelas"));

        s.setJurusan(
        request.getParameter("jurusan"));

        SiswaDAO dao =
        new SiswaDAO();

        dao.updateSiswa(s);

        response.sendRedirect("pages/dataSiswa.jsp");
    }
}