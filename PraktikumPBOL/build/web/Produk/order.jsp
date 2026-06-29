<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@include file="../db/koneksi.jsp"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Galeri Produk</title>

    <link rel="stylesheet"
          type="text/css"
          href="../asset/css/galeriProduk.css">

</head>
<body>

<h1>Galeri Produk</h1>

<div class="container">

    <div style="margin-bottom:20px;">

        <a href="tampilProduk.jsp" class="btn">
            Kembali ke Data Produk
        </a>

    </div>

    <div class="gallery">

<%
    try{

        Statement st =
            koneksi.createStatement();

        ResultSet rs =
            st.executeQuery(
                "SELECT * FROM data_produk"
            );

        while(rs.next()){

            int id =
                rs.getInt("id_produk");

            String nama =
                rs.getString("nama_produk");

            String jenis =
                rs.getString("jenis_produk");

            int harga =
                rs.getInt("harga_produk");

            String gambar =
                rs.getString("nama_gambar");
%>

        <div class="card">

            <a href="detailProduk.jsp?id=<%=id%>">
                <img src="../gambar/<%=gambar%>">
            </a>

            <div class="card-body">

                <div class="nama">
                    <%=nama%>
                </div>

                <div class="jenis">
                    <%=jenis%>
                </div>

                <div class="harga">
                    Rp <%=String.format("%,d", harga)%>
                </div>

                <a href="detailProduk.jsp?id=<%=id%>"
                   class="btn">
                    Lihat Detail
                </a>

            </div>

        </div>

<%
        }

        koneksi.close();

    }catch(Exception e){

        out.println(e);

    }
%>

    </div>

</div>

</body>
</html>