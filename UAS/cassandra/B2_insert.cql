SELECT * FROM pengguna WHERE id_pengguna = 1;

BEGIN BATCH
INSERT INTO laporan (id_laporan, id_pengguna, nama_pengguna, jenis_masalah, deskripsi, lokasi, status, tanggal_lapor)
VALUES (99, 1, 'Ani', 'air keruh', 'Uji praktikum', 'Kel. Taman, Madiun', 'terkirim', '2026-12-15 09:00:00+0000');
INSERT INTO laporan_by_jenis (jenis_masalah, tanggal_lapor, id_laporan, id_pengguna, nama_pengguna, deskripsi, lokasi, status)
VALUES ('air keruh', '2026-12-15 09:00:00+0000', 99, 1, 'Ani', 'Uji praktikum', 'Kel. Taman, Madiun', 'terkirim');
INSERT INTO laporan_by_pengguna (id_pengguna, tanggal_lapor, id_laporan, jenis_masalah, deskripsi, lokasi, status)
VALUES (1, '2026-12-15 09:00:00+0000', 99, 'air keruh', 'Uji praktikum', 'Kel. Taman, Madiun', 'terkirim');
INSERT INTO laporan_by_status (status, tanggal_lapor, id_laporan, id_pengguna, nama_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES ('terkirim', '2026-12-15 09:00:00+0000', 99, 1, 'Ani', 'air keruh', 'Uji praktikum', 'Kel. Taman, Madiun');
UPDATE pengguna SET total_laporan = 3 WHERE id_pengguna = 1;
APPLY BATCH;

SELECT id_laporan, nama_pengguna, jenis_masalah, lokasi, status FROM laporan WHERE id_laporan = 99;

SELECT id_laporan, nama_pengguna, status FROM laporan_by_status WHERE status = 'terkirim';
