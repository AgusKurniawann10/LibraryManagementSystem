package api;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.google.gson.Gson;

import dao.BukuDAO;
import model.Buku;

@WebServlet("/api/buku")
public class ApiBukuServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType(
        "application/json");

        response.setCharacterEncoding(
        "UTF-8");

        BukuDAO dao =
        new BukuDAO();

        List<Buku> list =
        dao.getAllBuku();

        Gson gson =
        new Gson();

        String json =
        gson.toJson(list);

        response.getWriter()
        .print(json);
    }
}