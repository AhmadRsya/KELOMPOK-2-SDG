-- Pengujian CRUD dengan laporan uji 107
USE airkita_db;

-- 1. CREATE
INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (26, '2026-11-07 13:15:00+0000', 107, 'Pandean', 'Taman', 'terkirim');

SELECT id_laporan, tanggal_lapor, kelurahan, status
FROM laporan_by_kelurahan
WHERE id_wilayah = 26;

-- 2. READ
SELECT id_laporan, tanggal_lapor, kelurahan, status
FROM laporan_by_kelurahan
WHERE id_wilayah = 26;

-- 3. UPDATE (seluruh primary key harus disebut)
UPDATE laporan_by_kelurahan SET status = 'sedang diproses'
WHERE id_wilayah = 26 AND tanggal_lapor = '2026-11-07 13:15:00+0000' AND id_laporan = 107;

SELECT id_laporan, status
FROM laporan_by_kelurahan
WHERE id_wilayah = 26 AND tanggal_lapor = '2026-11-07 13:15:00+0000' AND id_laporan = 107;

-- 4. DELETE
DELETE FROM laporan_by_kelurahan
WHERE id_wilayah = 26 AND tanggal_lapor = '2026-11-07 13:15:00+0000' AND id_laporan = 107;

SELECT id_laporan, tanggal_lapor, kelurahan, status
FROM laporan_by_kelurahan
WHERE id_wilayah = 26;
