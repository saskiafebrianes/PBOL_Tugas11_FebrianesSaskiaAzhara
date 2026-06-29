<%@page import="java.sql.*"%>
<%
if(session.getAttribute("username")==null){
    response.sendRedirect("../login/login.jsp");
}
%>

<%@include file="../db/koneksi.jsp"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Data Produk</title>

    <link rel="stylesheet"
          type="text/css"
          href="../asset/css/style.css">

</head>
<body>

<div class="container">

    <h2>Data Produk</h2>

    <a href="produk.jsp"
       class="btn-kembali">
       Tambah Produk
    </a>

    <br><br>

    <table border="1">

        <tr>
            <th>ID</th>
            <th>Nama</th>
            <th>Jenis</th>
            <th>Harga</th>
            <th>Stok</th>
            <th>Gambar</th>
        </tr>

        <%
        try{

            Statement st =
                koneksi.createStatement();

            ResultSet rs =
                st.executeQuery(
                    "SELECT * FROM data_produk"
                );

            while(rs.next()){
        %>

        <tr>

            <td>
                <%=rs.getInt("id_produk")%>
            </td>

            <td>
                <%=rs.getString("nama_produk")%>
            </td>

            <td>
                <%=rs.getString("jenis_produk")%>
            </td>

            <td>
                <%=rs.getInt("harga_produk")%>
            </td>

            <td>
                <%=rs.getInt("stok_produk")%>
            </td>

            <td>
                <img
                    src="../gambar/<%=rs.getString("nama_gambar")%>"
                    width="120">
            </td>

        </tr>

        <%
            }

        }catch(Exception e){

            out.println(
                "<tr><td colspan='6'>"
                + e.getMessage()
                + "</td></tr>"
            );

        }
        %>

    </table>

</div>

</body>
</html>