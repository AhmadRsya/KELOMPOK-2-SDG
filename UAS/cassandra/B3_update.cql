BEGIN BATCH
UPDATE laporan SET status = 'sedang diproses', id_admin = 1, tanggal_update = toTimestamp(now())
WHERE id_laporan = 99;
UPDATE laporan_by_jenis SET status = 'sedang diproses'
WHERE jenis_masalah = 'air keruh' AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
UPDATE laporan_by_pengguna SET status = 'sedang diproses'
WHERE id_pengguna = 1 AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
DELETE FROM laporan_by_status
WHERE status = 'terkirim' AND tanggal_lapor = '2026-12-15 09:00:00+0000' AND id_laporan = 99;
INSERT INTO laporan_by_status (status, tanggal_lapor, id_laporan, id_pengguna, nama_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES ('sedang diproses', '2026-12-15 09:00:00+0000', 99, 1, 'Ani', 'air keruh', 'Uji praktikum', 'Kel. Taman, Madiun');
APPLY BATCH;

SELECT id_laporan, status, id_admin, tanggal_update FROM laporan WHERE id_laporan = 99;

SELECT id_laporan, nama_pengguna, status FROM laporan_by_status WHERE status = 'sedang diproses';
