-- Index yang sudah ada
SHOW INDEX FROM laporan;

-- Tambah data dummy agar perbedaan performa terlihat (MySQL 8+)
SET SESSION cte_max_recursion_depth = 20000;

INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
WITH RECURSIVE n AS (
  SELECT 1 AS i UNION ALL SELECT i + 1 FROM n WHERE i < 20000
)
SELECT 1 + (i % 3),
       ELT(1 + (i % 6), 'air keruh','air berbau','air berwarna',
           'sampah di sungai','pencemaran sumber air','sanitasi tidak layak'),
       CONCAT('Data uji ', i),
       CONCAT('Lokasi ', i % 50)
FROM n;

-- Query dengan index (status, jenis_masalah)
EXPLAIN SELECT * FROM laporan WHERE status = 'terkirim';
EXPLAIN SELECT * FROM laporan WHERE jenis_masalah = 'air keruh';

-- Query tanpa index (kolom lokasi) -> type: ALL (full table scan)
EXPLAIN SELECT * FROM laporan WHERE lokasi = 'Lokasi 10';
EXPLAIN ANALYZE SELECT * FROM laporan WHERE lokasi = 'Lokasi 10';

-- Buat index lalu bandingkan
CREATE INDEX idx_laporan_lokasi ON laporan (lokasi);

EXPLAIN SELECT * FROM laporan WHERE lokasi = 'Lokasi 10';
EXPLAIN ANALYZE SELECT * FROM laporan WHERE lokasi = 'Lokasi 10';

-- Analisis JOIN + GROUP BY
EXPLAIN SELECT p.nama, COUNT(*) AS jumlah
FROM laporan l JOIN pengguna p ON p.id_pengguna = l.id_pengguna
GROUP BY p.nama;

-- Statistik ukuran tabel
SELECT TABLE_NAME, TABLE_ROWS,
       ROUND(DATA_LENGTH/1024, 2) AS data_kb,
       ROUND(INDEX_LENGTH/1024, 2) AS index_kb
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE();

-- Bersihkan data dummy & index uji
DELETE FROM laporan WHERE deskripsi LIKE 'Data uji %';
DROP INDEX idx_laporan_lokasi ON laporan;
