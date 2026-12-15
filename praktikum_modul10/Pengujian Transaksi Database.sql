-- Transaksi berhasil: tambah laporan + update total_laporan
START TRANSACTION;

INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (3, 'air keruh', 'Air keran keruh pagi ini', 'Kec. Taman, Madiun');

UPDATE pengguna SET total_laporan = total_laporan + 1
WHERE id_pengguna = 3;

COMMIT;

SELECT * FROM pengguna WHERE id_pengguna = 3;

-- Transaksi dibatalkan: ROLLBACK
START TRANSACTION;

INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (2, 'sampah di sungai', 'Uji rollback', 'Sungai Madiun');

UPDATE pengguna SET total_laporan = total_laporan + 1
WHERE id_pengguna = 2;

SELECT * FROM pengguna WHERE id_pengguna = 2;  -- terlihat bertambah

ROLLBACK;

SELECT * FROM pengguna WHERE id_pengguna = 2;  -- kembali seperti semula

-- Transaksi gagal di tengah jalan (id_pengguna 99 tidak ada)
START TRANSACTION;

UPDATE pengguna SET total_laporan = total_laporan + 1 WHERE id_pengguna = 1;

INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (99, 'air berbau', 'Pengguna tidak ada', 'Madiun');  -- ERROR FK

ROLLBACK;

-- SAVEPOINT
START TRANSACTION;

UPDATE laporan SET status = 'sedang diproses', id_admin = 1 WHERE id_laporan = 2;
SAVEPOINT setelah_proses;

UPDATE laporan SET status = 'selesai', tanggal_update = NOW() WHERE id_laporan = 2;
ROLLBACK TO SAVEPOINT setelah_proses;

COMMIT;

SELECT id_laporan, status FROM laporan WHERE id_laporan = 2;  -- 'sedang diproses'
