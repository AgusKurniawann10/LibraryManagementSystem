package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.PeminjamanDAO;

@WebServlet("/KembalikanBukuServlet")
public class KembalikanBukuServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        PeminjamanDAO dao =
        new PeminjamanDAO();

        dao.kembalikanBuku(id);

        response.sendRedirect("pages/riwayat.jsp");
    }
}