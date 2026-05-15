package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import koneksi.Koneksi;

public class PeminjamanDAO {

    Connection conn = Koneksi.getKoneksi();

    public void pinjamBuku(int idBuku,int idSiswa){

        try{

            String sql =
            "INSERT INTO peminjaman(id_buku,id_siswa,status) " +
            "VALUES(?,?,'Dipinjam')";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, idBuku);
            ps.setInt(2, idSiswa);

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }

    public void kembalikanBuku(int id){

        try{

            String sql =
            "UPDATE peminjaman " +
            "SET tanggal_kembali=NOW(), " +
            "status='Dikembalikan' " +
            "WHERE id_pinjam=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}