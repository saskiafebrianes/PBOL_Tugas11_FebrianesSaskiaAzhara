<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Connection conn = null;
    PreparedStatement pst = null;

    try {

        String noIdentitas = request.getParameter("no_identitas");
        String nama = request.getParameter("nama");
        String alamat = request.getParameter("alamat");
        String jenisKelamin = request.getParameter("jenis_kelamin");
        String noHp = request.getParameter("no_hp");
        String email = request.getParameter("email");
        String tanggalLahir = request.getParameter("tanggal_lahir");
        String tanggalDaftar = request.getParameter("tanggal_daftar");

        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/formsesi4",
            "root",
            ""
        );

        String query =
            "INSERT INTO pelanggan " +
            "(no_identitas, nama, alamat, jenis_kelamin, no_hp, email, tanggal_lahir, tanggal_daftar) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        pst = conn.prepareStatement(query);

        pst.setString(1, noIdentitas);
        pst.setString(2, nama);
        pst.setString(3, alamat);
        pst.setString(4, jenisKelamin);
        pst.setString(5, noHp);
        pst.setString(6, email);
        pst.setString(7, tanggalLahir);
        pst.setString(8, tanggalDaftar);

        pst.executeUpdate();

        response.sendRedirect("tampilDataPelanggan.jsp?pesan=sukses");

    } catch(Exception e) {

        out.println("Gagal menyimpan data : " + e.getMessage());

    } finally {

        try {
            if(pst != null) pst.close();
            if(conn != null) conn.close();
        } catch(Exception e) {
        }

    }
%>