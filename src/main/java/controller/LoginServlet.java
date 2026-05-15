package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import koneksi.Koneksi;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
        request.getParameter("username");

        String password =
        request.getParameter("password");

        try{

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

            if(rs.next()){

                HttpSession session =
                request.getSession();

                session.setAttribute("login", username);

                response.sendRedirect("pages/dashboard.jsp");

            }else{

                response.sendRedirect("index.jsp");
            }

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}