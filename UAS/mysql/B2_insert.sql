START TRANSACTION;

INSERT INTO laporan (id_laporan, id_pengguna, jenis_masalah, deskripsi, lokasi, tanggal_lapor)
VALUES (99, 1, 'air keruh', 'Uji praktikum', 'Kel. Taman, Madiun', '2026-12-15 09:00:00');

UPDATE pengguna SET total_laporan = total_laporan + 1 WHERE id_pengguna = 1;

COMMIT;

SELECT l.id_laporan, p.nama, l.jenis_masalah, l.lokasi, l.status, p.total_laporan
FROM laporan l
JOIN pengguna p ON p.id_pengguna = l.id_pengguna
WHERE l.id_laporan = 99;
