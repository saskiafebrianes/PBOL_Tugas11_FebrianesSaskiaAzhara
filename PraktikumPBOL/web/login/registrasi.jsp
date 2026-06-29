<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrasi - User System</title>
    <link rel="stylesheet" type="text/css" href="../asset/css/style.css">
</head>
<body>

<div class="container login-box">

    <h2>Form Registrasi</h2>

    <%
        String pesan = request.getParameter("pesan");

        if(pesan != null){

            if(pesan.equals("gagal")){
                out.println("<font color='red'>Username sudah digunakan</font>");
            }

            else if(pesan.equals("sukses")){
                out.println("<font color='green'>Registrasi berhasil, silakan login</font>");
            }

        }
    %>

    <form action="prosesRegistrasi.jsp" method="post">

        <label>Username</label>
        <input
            type="text"
            name="username"
            placeholder="Masukkan username"
            required
        >

        <label>Password</label>
        <input
            type="password"
            name="password"
            placeholder="Masukkan password"
            required
        >

        <label>Level</label>
        <select name="level" required>
            <option value="">-- Pilih Level --</option>
            <option value="Admin">Admin</option>
            <option value="User">User</option>
        </select>

        <input
            type="submit"
            value="Daftar"
        >

    </form>

    <div class="footer-link">
        Sudah punya akun?
        <a href="login.jsp">Login disini</a>
    </div>

</div>

</body>
</html>