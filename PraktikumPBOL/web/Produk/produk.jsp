<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
if(session.getAttribute("username")==null){
    response.sendRedirect("../login/login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Input Produk</title>
</head>
<body>

<h2>Input Produk</h2>

<form action="../uploadProduk"
      method="post"
      enctype="multipart/form-data">

    <table>
        <tr>
            <td>Nama Produk</td>
            <td><input type="text" name="nmproduk" required></td>
        </tr>

        <tr>
            <td>Jenis Produk</td>
            <td><input type="text" name="jnsproduk" required></td>
        </tr>

        <tr>
            <td>Harga Produk</td>
            <td><input type="number" name="hrgproduk" required></td>
        </tr>

        <tr>
            <td>Stok Produk</td>
            <td><input type="number" name="stokproduk" required></td>
        </tr>

        <tr>
            <td>Gambar Produk</td>
            <td><input type="file" name="gambar" required></td>
        </tr>

        <tr>
            <td colspan="2">
                <input type="submit" value="Simpan Produk">
            </td>
        </tr>
    </table>

</form>

</body>
</html>