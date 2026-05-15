package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import koneksi.Koneksi;
import model.Siswa;

public class SiswaDAO {

    Connection conn = Koneksi.getKoneksi();

    public void tambahSiswa(Siswa s){

        try{

            String sql =
            "INSERT INTO siswa(nis,nama,kelas,jurusan) VALUES(?,?,?,?)";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setString(1, s.getNis());
            ps.setString(2, s.getNama());
            ps.setString(3, s.getKelas());
            ps.setString(4, s.getJurusan());

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }

    public List<Siswa> getAllSiswa(){

        List<Siswa> list =
        new ArrayList<Siswa>();

        try{

            String sql =
            "SELECT * FROM siswa";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()){

                Siswa s =
                new Siswa();

                s.setIdSiswa(rs.getInt("id_siswa"));
                s.setNis(rs.getString("nis"));
                s.setNama(rs.getString("nama"));
                s.setKelas(rs.getString("kelas"));
                s.setJurusan(rs.getString("jurusan"));

                list.add(s);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    public Siswa getById(int id){

        Siswa s = new Siswa();

        try{

            String sql =
            "SELECT * FROM siswa WHERE id_siswa=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                s.setIdSiswa(rs.getInt("id_siswa"));
                s.setNis(rs.getString("nis"));
                s.setNama(rs.getString("nama"));
                s.setKelas(rs.getString("kelas"));
                s.setJurusan(rs.getString("jurusan"));
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return s;
    }

    public void updateSiswa(Siswa s){

        try{

            String sql =
            "UPDATE siswa SET nis=?,nama=?,kelas=?,jurusan=? WHERE id_siswa=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setString(1, s.getNis());
            ps.setString(2, s.getNama());
            ps.setString(3, s.getKelas());
            ps.setString(4, s.getJurusan());
            ps.setInt(5, s.getIdSiswa());

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }

    public void hapusSiswa(int id){

        try{

            String sql =
            "DELETE FROM siswa WHERE id_siswa=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }

    public int totalSiswa(){

        int total = 0;

        try{

            String sql =
            "SELECT COUNT(*) as total FROM siswa";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                total =
                rs.getInt("total");
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return total;
    }
}