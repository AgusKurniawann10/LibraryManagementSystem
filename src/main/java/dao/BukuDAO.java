package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

import koneksi.Koneksi;
import model.Buku;

public class BukuDAO {

    Connection conn =
    Koneksi.getKoneksi();


    public void tambahBuku(Buku b) {

        try {

            String sql =
            "INSERT INTO buku(" +

            "title," +
            "author," +
            "coAuthor," +
            "edition," +
            "isbn," +
            "cover," +
            "ketersediaan," +
            "tahun," +
            "tipe," +
            "bahasa," +
            "seri," +
            "noPanggil," +
            "type," +
            "deskripsi," +
            "penerbit," +
            "klasifikasi," +
            "tipeIsi," +
            "tipeMedia," +
            "tipePembawa," +
            "subjek," +
            "infoDetailSpesifik," +
            "pernyataan," +
            "tanggungJawab," +
            "copies," +
            "versiLain," +
            "lampiranBerkas" +

            ") VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getCoAuthor());
            ps.setString(4, b.getEdition());
            ps.setString(5, b.getIsbn());
            ps.setString(6, b.getCover());

            ps.setInt(7, b.getKetersediaan());

            ps.setInt(8, b.getTahun());

            ps.setString(9, b.getTipe());
            ps.setString(10, b.getBahasa());
            ps.setString(11, b.getSeri());
            ps.setString(12, b.getNoPanggil());
            ps.setString(13, b.getType());
            ps.setString(14, b.getDeskripsi());
            ps.setString(15, b.getPenerbit());
            ps.setString(16, b.getKlasifikasi());
            ps.setString(17, b.getTipeIsi());
            ps.setString(18, b.getTipeMedia());
            ps.setString(19, b.getTipePembawa());
            ps.setString(20, b.getSubjek());
            ps.setString(21, b.getInfoDetailSpesifik());
            ps.setString(22, b.getPernyataan());
            ps.setString(23, b.getTanggungJawab());
            ps.setString(24, b.getCopies());
            ps.setString(25, b.getVersiLain());
            ps.setString(26, b.getLampiranBerkas());

            ps.executeUpdate();

        } catch(Exception e) {

            e.printStackTrace();
        }
    }

    /*
     * =========================================
     * GET ALL BUKU
     * =========================================
     */

    public List<Buku> getAllBuku(){

        List<Buku> list =
        new ArrayList<Buku>();

        try{

            String sql =
            "SELECT * FROM buku";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()){

                Buku b =
                new Buku();

                b.setId(rs.getInt("id"));

                b.setTitle(rs.getString("title"));

                b.setAuthor(rs.getString("author"));

                b.setCoAuthor(rs.getString("coAuthor"));

                b.setEdition(rs.getString("edition"));

                b.setIsbn(rs.getString("isbn"));

                b.setCover(rs.getString("cover"));

                b.setKetersediaan(
                rs.getInt("ketersediaan"));

                b.setTahun(
                rs.getInt("tahun"));

                b.setTipe(
                rs.getString("tipe"));

                b.setBahasa(
                rs.getString("bahasa"));

                b.setSeri(
                rs.getString("seri"));

                b.setNoPanggil(
                rs.getString("noPanggil"));

                b.setType(
                rs.getString("type"));

                b.setDeskripsi(
                rs.getString("deskripsi"));

                b.setPenerbit(
                rs.getString("penerbit"));

                b.setKlasifikasi(
                rs.getString("klasifikasi"));

                b.setTipeIsi(
                rs.getString("tipeIsi"));

                b.setTipeMedia(
                rs.getString("tipeMedia"));

                b.setTipePembawa(
                rs.getString("tipePembawa"));

                b.setSubjek(
                rs.getString("subjek"));

                b.setInfoDetailSpesifik(
                rs.getString("infoDetailSpesifik"));

                b.setPernyataan(
                rs.getString("pernyataan"));

                b.setTanggungJawab(
                rs.getString("tanggungJawab"));

                b.setCopies(
                rs.getString("copies"));

                b.setVersiLain(
                rs.getString("versiLain"));

                b.setLampiranBerkas(
                rs.getString("lampiranBerkas"));

                list.add(b);
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        return list;
    }

    /*
     * =========================================
     * GET BUKU BY ID
     * =========================================
     */

    public Buku getById(int id){

        Buku b =
        new Buku();

        try{

            String sql =
            "SELECT * FROM buku WHERE id=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                b.setId(rs.getInt("id"));

                b.setTitle(
                rs.getString("title"));

                b.setAuthor(
                rs.getString("author"));

                b.setCoAuthor(
                rs.getString("coAuthor"));

                b.setEdition(
                rs.getString("edition"));

                b.setIsbn(
                rs.getString("isbn"));

                b.setCover(
                rs.getString("cover"));

                b.setKetersediaan(
                rs.getInt("ketersediaan"));

                b.setTahun(
                rs.getInt("tahun"));

                b.setTipe(
                rs.getString("tipe"));

                b.setBahasa(
                rs.getString("bahasa"));

                b.setSeri(
                rs.getString("seri"));

                b.setNoPanggil(
                rs.getString("noPanggil"));

                b.setType(
                rs.getString("type"));

                b.setDeskripsi(
                rs.getString("deskripsi"));

                b.setPenerbit(
                rs.getString("penerbit"));

                b.setKlasifikasi(
                rs.getString("klasifikasi"));

                b.setTipeIsi(
                rs.getString("tipeIsi"));

                b.setTipeMedia(
                rs.getString("tipeMedia"));

                b.setTipePembawa(
                rs.getString("tipePembawa"));

                b.setSubjek(
                rs.getString("subjek"));

                b.setInfoDetailSpesifik(
                rs.getString("infoDetailSpesifik"));

                b.setPernyataan(
                rs.getString("pernyataan"));

                b.setTanggungJawab(
                rs.getString("tanggungJawab"));

                b.setCopies(
                rs.getString("copies"));

                b.setVersiLain(
                rs.getString("versiLain"));

                b.setLampiranBerkas(
                rs.getString("lampiranBerkas"));
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        return b;
    }

   

    public void updateBuku(Buku b){

        try{

            String sql =
            "UPDATE buku SET " +

            "title=?," +
            "author=?," +
            "coAuthor=?," +
            "edition=?," +
            "isbn=?," +
            "cover=?," +
            "ketersediaan=?," +
            "tahun=?," +
            "tipe=?," +
            "bahasa=?," +
            "seri=?," +
            "noPanggil=?," +
            "type=?," +
            "deskripsi=?," +
            "penerbit=?," +
            "klasifikasi=?," +
            "tipeIsi=?," +
            "tipeMedia=?," +
            "tipePembawa=?," +
            "subjek=?," +
            "infoDetailSpesifik=?," +
            "pernyataan=?," +
            "tanggungJawab=?," +
            "copies=?," +
            "versiLain=?," +
            "lampiranBerkas=? " +

            "WHERE id=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getCoAuthor());
            ps.setString(4, b.getEdition());
            ps.setString(5, b.getIsbn());
            ps.setString(6, b.getCover());

            ps.setInt(7, b.getKetersediaan());

            ps.setInt(8, b.getTahun());

            ps.setString(9, b.getTipe());
            ps.setString(10, b.getBahasa());
            ps.setString(11, b.getSeri());
            ps.setString(12, b.getNoPanggil());
            ps.setString(13, b.getType());
            ps.setString(14, b.getDeskripsi());
            ps.setString(15, b.getPenerbit());
            ps.setString(16, b.getKlasifikasi());
            ps.setString(17, b.getTipeIsi());
            ps.setString(18, b.getTipeMedia());
            ps.setString(19, b.getTipePembawa());
            ps.setString(20, b.getSubjek());
            ps.setString(21, b.getInfoDetailSpesifik());
            ps.setString(22, b.getPernyataan());
            ps.setString(23, b.getTanggungJawab());
            ps.setString(24, b.getCopies());
            ps.setString(25, b.getVersiLain());
            ps.setString(26, b.getLampiranBerkas());

            ps.setInt(27, b.getId());

            ps.executeUpdate();

        } catch(Exception e){

            e.printStackTrace();
        }
    }

    

    public void hapusBuku(int id){

        try{

            String sql =
            "DELETE FROM buku WHERE id=?";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

        } catch(Exception e){

            e.printStackTrace();
        }
    }


    public int totalBuku(){

        int total = 0;

        try{

            String sql =
            "SELECT COUNT(*) as total FROM buku";

            PreparedStatement ps =
            conn.prepareStatement(sql);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                total =
                rs.getInt("total");
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        return total;
    }
}