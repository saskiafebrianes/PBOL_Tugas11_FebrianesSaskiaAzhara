<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Data Pelanggan</title>

    <link rel="stylesheet" type="text/css" href="../asset/css/style.css">

</head>

<body>

<div class="container">

    <h2>Selamat Data Admin</h2>
    <h2>Data Pelanggan</h2>

    <!-- HEADER MENU -->
    <div class="top-menu">

        <a href="index.jsp" class="btn-kembali">
            Tambah Data
        </a>

        <!-- FORM PENCARIAN -->
        <form method="get" action="tampilDataPelanggan.jsp" class="search-form">

            <input
                type="text"
                name="cari"
                class="search-input"
                placeholder="Cari nama pelanggan..."
                value="<%= request.getParameter("cari") != null ? request.getParameter("cari") : "" %>"
            >

            <button type="submit" class="btn-cari">
                Cari
            </button>

        </form>

    </div>

    <!-- TABLE -->
    <div class="table-container">

        <table>

            <tr>
                <th>ID</th>
                <th>No Identitas</th>
                <th>Nama</th>
                <th>Alamat</th>
                <th>Jenis Kelamin</th>
                <th>No HP</th>
                <th>Email</th>
                <th>Tanggal Lahir</th>
                <th>Tanggal Daftar</th>
                <th>Aksi</th>
            </tr>

            <%

                Connection conn = null;
                Statement st = null;
                ResultSet rs = null;

                try{

                    String cari = request.getParameter("cari");

                    Class.forName("com.mysql.cj.jdbc.Driver");

                    conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/formsesi4",
                        "root",
                        ""
                    );

                    st = conn.createStatement();

                    String query;

                    if(cari != null && !cari.equals("")){

                        query = "SELECT * FROM pelanggan " +
                                "WHERE nama LIKE '%"+cari+"%'";

                    } else {

                        query = "SELECT * FROM pelanggan";

                    }

                    rs = st.executeQuery(query);

                    while(rs.next()){

            %>

            <tr>
                <td><%= rs.getString("id_pelanggan") %></td>
                <td><%= rs.getString("no_identitas") %></td>
                <td><%= rs.getString("nama") %></td>
                <td><%= rs.getString("alamat") %></td>
                <td><%= rs.getString("jenis_kelamin") %></td>
                <td><%= rs.getString("no_hp") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("tanggal_lahir") %></td>
                <td><%= rs.getString("tanggal_daftar") %></td>
                <<td>
                    <a 
                        href="hapusDataPelanggan.jsp?id=<%= rs.getString("id_pelanggan") %>"
                        class="btn-hapus"
                        onclick="return confirm('Yakin ingin menghapus data ini?')">Hapus
                    </a>
                </td>
            </tr>

            <%

                    }

                }catch(Exception e){

                    out.println("<tr>");
                    out.println("<td colspan='9'>");
                    out.println("Koneksi gagal : " + e.getMessage());
                    out.println("</td>");
                    out.println("</tr>");

                }

            %>

        </table>

    </div>

</div>

</body>
</html>