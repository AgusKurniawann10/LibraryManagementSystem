package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.BukuDAO;

@WebServlet("/HapusBukuServlet")
public class HapusBukuServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(
        request.getParameter("id"));

        BukuDAO dao =
        new BukuDAO();

        dao.hapusBuku(id);

        response.sendRedirect(
        "pages/dataBuku.jsp");
    }
}