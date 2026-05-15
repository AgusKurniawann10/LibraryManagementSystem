package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import koneksi.Koneksi;
import model.Peminjaman;

public class RiwayatDAO {

    Connection conn = Koneksi.getKoneksi();

    public List<Peminjaman> getAllPeminjaman(){

        List<Peminjaman> list =
        new ArrayList<Peminjaman>();

        try{

            String sql =
            "SELECT " +
            "p.id_pinjam, " +
            "b.title, " +
            "s.nama, " +
            "p.tanggal_pinjam, " +
            "p.tanggal_kembali, " +
            "p.status " +
            "FROM peminjaman p " +
            "JOIN buku b ON p.id_buku = b.id " +
            "JOIN siswa s ON p.id_siswa = s.id_siswa " +
            "ORDER BY p.id_pinjam DESC";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()){

                Peminjaman p =
                new Peminjaman();

                p.setIdPinjam(
                rs.getInt("id_pinjam"));

                p.setJudulBuku(
                rs.getString("title"));

                p.setNamaSiswa(
                rs.getString("nama"));

                p.setTanggalPinjam(
                rs.getString("tanggal_pinjam"));

                p.setTanggalKembali(
                rs.getString("tanggal_kembali"));

                p.setStatus(
                rs.getString("status"));

                list.add(p);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    public int totalDipinjam(){

        int total = 0;

        try{

            String sql =
            "SELECT COUNT(*) as total " +
            "FROM peminjaman " +
            "WHERE status='Dipinjam'";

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