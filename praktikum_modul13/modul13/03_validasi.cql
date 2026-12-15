-- Validasi jumlah dan isi data
USE airkita_db;

SELECT COUNT(*) FROM laporan_by_kelurahan;                        -- 6
SELECT COUNT(*) FROM laporan_by_kelurahan WHERE id_wilayah = 26;  -- 3
SELECT COUNT(*) FROM laporan_by_kelurahan WHERE id_wilayah = 20;  -- 2
SELECT COUNT(*) FROM laporan_by_kelurahan WHERE id_wilayah = 1;   -- 1

SELECT * FROM laporan_by_kelurahan;
