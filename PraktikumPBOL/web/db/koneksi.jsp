<%@page import="java.sql.*"%>

<%
    Connection koneksi = null;
    
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/formsesi4";
        koneksi = DriverManager.getConnection(url,"root","");
        
        System.out.println("Koneksi berhasil!");
        
    } catch(Exception e){
        System.out.println("Koneksi gagal: " + e.getMessage());
    }
%>