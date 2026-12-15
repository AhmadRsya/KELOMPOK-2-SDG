-- Sengaja salah: pengguna 999 tidak ada, jadi harus ditolak (ERROR 1452)
INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (999, 'air keruh', 'Uji FK', 'Madiun');
