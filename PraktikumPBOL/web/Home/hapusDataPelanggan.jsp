<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("username") == null){
        response.sendRedirect("../login/login.jsp");
    }

    String id = request.getParameter("id");

    Connection conn = null;
    Statement st = null;

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/formsesi4",
            "root",
            ""
        );

        st = conn.createStatement();

        String query = "DELETE FROM pelanggan WHERE id_pelanggan='"+id+"'";

        st.executeUpdate(query);

        response.sendRedirect("tampilDataPelanggan.jsp");

    }catch(Exception e){
        out.println("Gagal hapus data : " + e.getMessage());
    }
%>