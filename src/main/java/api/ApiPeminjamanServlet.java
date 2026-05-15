package api;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

import dao.RiwayatDAO;
import model.Peminjaman;

@WebServlet("/api/peminjaman")
public class ApiPeminjamanServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        RiwayatDAO dao = new RiwayatDAO();

        List<Peminjaman> list =
        dao.getAllPeminjaman();

        Map<String,Object> result =
        new HashMap<>();

        result.put("success", true);
        result.put("message", "Berhasil mengambil data peminjaman");
        result.put("total", list.size());
        result.put("data", list);

        Gson gson = new Gson();

        String json = gson.toJson(result);

        PrintWriter out = response.getWriter();

        out.print(json);
        out.flush();
    }
}