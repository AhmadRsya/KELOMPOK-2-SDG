UPDATE laporan
SET status = 'sedang diproses', id_admin = 1, tanggal_update = NOW()
WHERE id_laporan = 99;

SELECT id_laporan, status, id_admin, tanggal_update
FROM laporan
WHERE id_laporan = 99;
