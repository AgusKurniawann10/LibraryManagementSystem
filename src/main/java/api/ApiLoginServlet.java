package api;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

import koneksi.Koneksi;

@WebServlet("/api/login")
public class ApiLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String username =
        request.getParameter("username");

        String password =
        request.getParameter("password");

        Map<String,Object> result =
        new HashMap<>();

        try {

            Connection conn =
            Koneksi.getKoneksi();

            String sql =
            "SELECT * FROM admin WHERE username=? AND password=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                result.put("success", true);
                result.put("message", "Login berhasil");
                result.put("username", username);

            } else {

                result.put("success", false);
                result.put("message", "Username atau password salah");
            }

        } catch(Exception e) {

            result.put("success", false);
            result.put("message", e.getMessage());
        }

        Gson gson = new Gson();

        String json = gson.toJson(result);

        PrintWriter out =
        response.getWriter();

        out.print(json);
        out.flush();
    }
}