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

import dao.SiswaDAO;
import model.Siswa;

@WebServlet("/api/siswa")
public class ApiSiswaServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        SiswaDAO dao = new SiswaDAO();

        List<Siswa> list = dao.getAllSiswa();

        Map<String,Object> result =
        new HashMap<>();

        result.put("success", true);
        result.put("message", "Berhasil mengambil data siswa");
        result.put("total", list.size());
        result.put("data", list);

        Gson gson = new Gson();

        String json = gson.toJson(result);

        PrintWriter out = response.getWriter();

        out.print(json);
        out.flush();
    }
}