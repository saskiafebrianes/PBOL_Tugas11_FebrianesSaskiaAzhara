import java.io.File;
import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet(urlPatterns = {"/uploadProduk"})
@MultipartConfig
public class uploadProduk extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // Ambil data form
            String namaProduk =
                    request.getParameter("nmproduk");

            String jenisProduk =
                    request.getParameter("jnsproduk");

            String hargaProduk =
                    request.getParameter("hrgproduk");

            String stokProduk =
                    request.getParameter("stokproduk");

            // Ambil file gambar
            Part filePart =
                    request.getPart("gambar");

            String namaFile =
                    filePart.getSubmittedFileName();

            // Folder upload
            String folder =
                    getServletContext()
                            .getRealPath("/gambar");

            File dir = new File(folder);

            if (!dir.exists()) {
                dir.mkdirs();
            }

            // Simpan file
            filePart.write(
                    folder
                    + File.separator
                    + namaFile
            );

            // Koneksi database
            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );

            Connection koneksi =
                    DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/formsesi4",
                            "root",
                            ""
                    );

            // Simpan ke tabel
            PreparedStatement ps =
                    koneksi.prepareStatement(
                            "INSERT INTO data_produk "
                            + "(nama_produk,"
                            + "jenis_produk,"
                            + "harga_produk,"
                            + "stok_produk,"
                            + "nama_gambar) "
                            + "VALUES(?,?,?,?,?)"
                    );

            ps.setString(1, namaProduk);
            ps.setString(2, jenisProduk);

            ps.setInt(
                    3,
                    Integer.parseInt(hargaProduk)
            );

            ps.setInt(
                    4,
                    Integer.parseInt(stokProduk)
            );

            ps.setString(5, namaFile);

            int hasil =
                    ps.executeUpdate();

            ps.close();
            koneksi.close();

            if (hasil > 0) {

                response.sendRedirect(
                        "Produk/tampilProduk.jsp"
                );

            } else {

                response.getWriter().println(
                        "Data gagal disimpan"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html"
            );

            response.getWriter().println(
                    "<h3>Error :</h3>"
            );

            response.getWriter().println(
                    e.getMessage()
            );
        }
    }
}