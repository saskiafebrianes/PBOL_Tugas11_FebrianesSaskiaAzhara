<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="../db/koneksi.jsp" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if(username == null || password == null ||
       username.equals("") || password.equals("")){
        response.sendRedirect("login.jsp?pesan=kosong");
    }else{
        try{
            Statement st = koneksi.createStatement();
            String query =
                "SELECT * FROM user " +
                "WHERE username='"+username+"' " +
                "AND password='"+password+"'";
            ResultSet rs = st.executeQuery(query);

            if(rs.next()){
                session.setAttribute(
                    "username",
                    rs.getString("username")
                );

                session.setAttribute(
                    "level",
                    rs.getString("level")
                );

                response.sendRedirect(
                    "../Home/tampilDataPelanggan.jsp"
                );
            }else{
                response.sendRedirect(
                    "login.jsp?pesan=gagal"
                );
            }
        }catch(Exception e){
            out.println(
                "Login gagal : " + e.getMessage()
            );
        }
    }
%>

...  
<%
        String pesan = request.getParameter("pesan");

        if(pesan != null){
            if(pesan.equals("gagal")){
                out.println("<font color='red'>Username / Password Salah</font>");
            }
            else if(pesan.equals("kosong")){
                out.println("<font color='orange'>Username dan Password Harus Diisi</font>");
            }
        }
    %>...