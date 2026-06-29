<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="../db/koneksi.jsp" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String level = request.getParameter("level");

    if(username == null || password == null || level == null ||
       username.equals("") || password.equals("") || level.equals("")){

        response.sendRedirect("registrasi.jsp?pesan=kosong");

    }else{

        try{

            Statement st = koneksi.createStatement();

            String cekUser =
                "SELECT * FROM user " +
                "WHERE username='"+username+"'";

            ResultSet rs = st.executeQuery(cekUser);

            if(rs.next()){

                response.sendRedirect(
                    "registrasi.jsp?pesan=gagal"
                );

            }else{

                String query =
                    "INSERT INTO user(username,password,level) " +
                    "VALUES('"+username+"','"+password+"','"+level+"')";

                st.executeUpdate(query);

                response.sendRedirect(
                    "login.jsp?pesan=sukses"
                );

            }

        }catch(Exception e){

            out.println(
                "Registrasi gagal : " + e.getMessage()
            );

        }

    }
%>