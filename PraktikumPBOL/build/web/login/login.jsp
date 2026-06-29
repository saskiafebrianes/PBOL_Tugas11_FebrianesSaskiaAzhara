<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - User System</title>
    <link rel="stylesheet" type="text/css" href="../asset/css/style.css">
</head>
<body>

<div class="container">
    <h2>Form Login</h2>
    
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
    %>

    <form action="prosesLogin.jsp" method="post">
        
        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="Masukkan username anda" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Masukkan password anda" required>

        <input type="submit" value="Login">

    </form>
    
    <div class="footer-link">
        Belum punya akun? <a href="registrasi.jsp">Daftar disini</a>
    </div>
    
</div>
</body>
</html>