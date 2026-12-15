SELECT l.id_laporan, p.nama, l.jenis_masalah, l.lokasi, l.status
FROM laporan l
JOIN pengguna p ON p.id_pengguna = l.id_pengguna
WHERE l.jenis_masalah = 'air keruh';
