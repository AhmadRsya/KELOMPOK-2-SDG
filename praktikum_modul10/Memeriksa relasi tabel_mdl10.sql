-- Daftar tabel
SHOW TABLES;

-- Struktur tiap tabel
DESCRIBE admin;
DESCRIBE artikel;
DESCRIBE laporan;
DESCRIBE pengguna;
DESCRIBE saran;

-- Semua foreign key (relasi) di database ini
SELECT
  TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME,
  REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Aturan ON DELETE / ON UPDATE tiap relasi
SELECT CONSTRAINT_NAME, TABLE_NAME, REFERENCED_TABLE_NAME,
       DELETE_RULE, UPDATE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE();

-- Tes relasi dengan JOIN
SELECT l.id_laporan, p.nama AS pelapor, l.jenis_masalah, l.status
FROM laporan l
JOIN pengguna p ON p.id_pengguna = l.id_pengguna;

SELECT l.id_laporan, a.nama AS admin_penanggung_jawab
FROM laporan l
LEFT JOIN admin a ON a.id_admin = l.id_admin;

SELECT s.id_saran, p.nama, s.isi_saran
FROM saran s
JOIN pengguna p ON p.id_pengguna = s.id_pengguna;

SELECT ar.judul, a.nama AS penulis
FROM artikel ar
JOIN admin a ON a.id_admin = ar.id_admin;

-- Cek data yatim (harus 0 baris)
SELECT * FROM laporan
WHERE id_pengguna NOT IN (SELECT id_pengguna FROM pengguna);

-- Cek total_laporan sesuai jumlah laporan sebenarnya
SELECT p.id_pengguna, p.nama, p.total_laporan,
       COUNT(l.id_laporan) AS jumlah_asli
FROM pengguna p
LEFT JOIN laporan l ON l.id_pengguna = p.id_pengguna
GROUP BY p.id_pengguna, p.nama, p.total_laporan;
