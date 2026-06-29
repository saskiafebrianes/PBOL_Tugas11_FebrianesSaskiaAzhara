<%@page import="java.io.*"%>
<%@page import="java.sql.*"%>
<%@page import="java.util.Collection"%>
<%@page import="jakarta.servlet.http.Part"%>
<%@include file="../db/koneksi.jsp"%>

<%
String namaProduk = "";
String jenisProduk = "";
String hargaProduk = "";
String stokProduk = "";
String namaFile = "";

try{

    Collection<Part> parts = request.getParts();

    for(Part p : parts){

        String fieldName = p.getName();

        if(fieldName.equals("nmproduk")){

            namaProduk =
                new String(
                    p.getInputStream().readAllBytes(),
                    "UTF-8"
                ).trim();
        }

        else if(fieldName.equals("jnsproduk")){

            jenisProduk =
                new String(
                    p.getInputStream().readAllBytes(),
                    "UTF-8"
                ).trim();
        }

        else if(fieldName.equals("hrgproduk")){

            hargaProduk =
                new String(
                    p.getInputStream().readAllBytes(),
                    "UTF-8"
                ).trim();
        }

        else if(fieldName.equals("stokproduk")){

            stokProduk =
                new String(
                    p.getInputStream().readAllBytes(),
                    "UTF-8"
                ).trim();
        }

        else if(fieldName.equals("gambar")){

            namaFile =
                p.getSubmittedFileName();

            if(namaFile != null && !namaFile.equals("")){

                String uploadPath =
                    application.getRealPath("/")
                    + "gambar"
                    + File.separator
                    + namaFile;

                p.write(uploadPath);
            }
        }
    }

    PreparedStatement ps =
        koneksi.prepareStatement(
            "INSERT INTO data_produk "+
            "(nama_produk,jenis_produk,harga_produk,stok_produk,nama_gambar) "+
            "VALUES(?,?,?,?,?)"
        );

    ps.setString(1, namaProduk);
    ps.setString(2, jenisProduk);
    ps.setInt(3, Integer.parseInt(hargaProduk));
    ps.setInt(4, Integer.parseInt(stokProduk));
    ps.setString(5, namaFile);

    int hasil = ps.executeUpdate();

    if(hasil > 0){

        response.sendRedirect(
            "tampilProduk.jsp"
        );

    }else{

        out.println("<h3>Data gagal disimpan</h3>");
    }

}catch(Exception e){

    out.println("<h3>Error Upload</h3>");
    out.println("<pre>");

    e.printStackTrace(
        new java.io.PrintWriter(out)
    );

    out.println("</pre>");
}
%>