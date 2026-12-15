-- Query sesuai workload: laporan satu kelurahan pada rentang tanggal
USE airkita_db;

SELECT id_laporan, tanggal_lapor, kelurahan, status
FROM laporan_by_kelurahan
WHERE id_wilayah = 26 AND tanggal_lapor >= '2026-11-03 00:00:00+0000';

-- Sengaja ditolak (InvalidRequest) karena tidak memakai partition key
SELECT * FROM laporan_by_kelurahan WHERE status = 'selesai';
