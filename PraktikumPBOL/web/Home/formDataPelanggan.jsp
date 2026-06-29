<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Form Data Pelanggan</title>

    <link rel="stylesheet" type="text/css" href="../asset/css/style.css">

</head>

<body>

<div class="container">

    <h2>Form Data Pelanggan</h2>

    <form action="prosesInputData.jsp" method="post">

        <label>No Identitas</label>
        <input
            type="text"
            name="no_identitas"
            placeholder="Masukkan nomor identitas"
            required
        >

        <label>Nama</label>
        <input
            type="text"
            name="nama"
            placeholder="Masukkan nama pelanggan"
            required
        >

        <label>Alamat</label>
        <textarea
            name="alamat"
            rows="4"
            placeholder="Masukkan alamat pelanggan"
            required
        ></textarea>

        <label>Jenis Kelamin</label>

        <div class="radio-group">

            <input
                type="radio"
                name="jenis_kelamin"
                value="Laki-Laki"
                required
            >
            Laki-Laki

            <input
                type="radio"
                name="jenis_kelamin"
                value="Perempuan"
            >
            Perempuan

        </div>

        <label>No HP</label>
        <input
            type="text"
            name="no_hp"
            placeholder="Masukkan nomor HP"
            required
        >

        <label>Email</label>
        <input
            type="email"
            name="email"
            placeholder="Masukkan email"
            required
        >

        <label>Tanggal Lahir</label>
        <input
            type="date"
            name="tanggal_lahir"
            required
        >

        <label>Tanggal Daftar</label>
        <input
            type="date"
            name="tanggal_daftar"
            required
        >

        <input
            type="submit"
            value="Simpan Data"
        >

    </form>

    <br>

    <a
        href="tampilDataPelanggan.jsp"
        class="btn-tampil"
    >
        Lihat Data Pelanggan
    </a>

</div>

</body>
</html>