START TRANSACTION;

DELETE FROM laporan WHERE id_laporan = 99;

UPDATE pengguna SET total_laporan = total_laporan - 1 WHERE id_pengguna = 1;

COMMIT;

SELECT COUNT(*) AS sisa_laporan_99 FROM laporan WHERE id_laporan = 99;

SELECT id_pengguna, nama, total_laporan FROM pengguna WHERE id_pengguna = 1;
