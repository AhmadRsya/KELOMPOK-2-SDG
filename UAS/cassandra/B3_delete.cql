BEGIN BATCH
DELETE FROM laporan WHERE id_laporan = 99;
DELETE FROM laporan_by_jenis
WHERE jenis_masalah = 'air keruh' AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
DELETE FROM laporan_by_pengguna
WHERE id_pengguna = 1 AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
DELETE FROM laporan_by_status
WHERE status = 'sedang diproses' AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
UPDATE pengguna SET total_laporan = 2 WHERE id_pengguna = 1;
APPLY BATCH;

SELECT * FROM laporan WHERE id_laporan = 99;

SELECT * FROM pengguna WHERE id_pengguna = 1;
