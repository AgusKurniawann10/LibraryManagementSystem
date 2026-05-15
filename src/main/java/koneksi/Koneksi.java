package koneksi;

import java.sql.Connection;
import java.sql.DriverManager;

public class Koneksi {

    private static Connection conn;

    public static Connection getKoneksi() {

        try {

            if(conn == null) {

                String url =
                "jdbc:mysql://localhost:3306/perpustakaan_sekolah"
                + "?useSSL=false"
                + "&allowPublicKeyRetrieval=true"
                + "&serverTimezone=Asia/Jakarta";

                String user = "root";
                String password = "root";

                Class.forName("com.mysql.cj.jdbc.Driver");

                conn =
                DriverManager.getConnection(url,user,password);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return conn;
    }
}