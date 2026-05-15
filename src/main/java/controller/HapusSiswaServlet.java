package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.SiswaDAO;

@WebServlet("/HapusSiswaServlet")
public class HapusSiswaServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        SiswaDAO dao =
        new SiswaDAO();

        dao.hapusSiswa(id);

        response.sendRedirect("pages/dataSiswa.jsp");
    }
}