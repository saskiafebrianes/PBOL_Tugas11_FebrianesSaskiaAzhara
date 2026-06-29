<%@include file="../db/koneksi.jsp"%>

<%
String ids = request.getParameter("id");

if(ids == null){
    response.sendRedirect("order.jsp");
    return;
}

int id = Integer.parseInt(ids);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detail Produk</title>

    <link rel="stylesheet"
          type="text/css"
          href="../asset/css/galeriProduk.css">

</head>
<body>

<%
try{

    PreparedStatement ps =
        koneksi.prepareStatement(
            "SELECT * FROM data_produk WHERE id_produk=?"
        );

    ps.setInt(1,id);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

        String nama =
            rs.getString("nama_produk");

        String jenis =
            rs.getString("jenis_produk");

        int harga =
            rs.getInt("harga_produk");

        int stok =
            rs.getInt("stok_produk");

        String gambar =
            rs.getString("nama_gambar");

        if(gambar == null || gambar.equals("")){
            gambar = "noimage.png";
        }
%>

<div class="container">

    <div class="detail-card">

        <div class="gambar">
            <img src="../gambar/<%=gambar%>"
                 alt="<%=nama%>">
        </div>

        <div class="info">

            <h1><%=nama%></h1>

            <p class="kategori">
                Jenis Produk :
                <strong><%=jenis%></strong>
            </p>

            <p class="stok">
                Stok :
                <strong><%=stok%></strong>
            </p>

            <h2>
                Rp
                <%=String.format("%,d",harga).replace(',', '.')%>
            </h2>

            <a href="order.jsp"
               class="btn-kembali">
                Kembali ke Galeri
            </a>

        </div>

    </div>

</div>

<%
    }else{
%>

<h2 style="text-align:center;color:red;">
    Produk tidak ditemukan
</h2>

<%
    }

}catch(Exception e){

    out.println(e);

}
%>

</body>
</html>