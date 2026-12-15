-- CREATE
INSERT INTO pengguna (nama, total_laporan) VALUES ('Dewi', 0);

INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (4, 'air berwarna', 'Air sumur berwarna kekuningan', 'Kec. Kartoharjo, Madiun');

INSERT INTO saran (id_pengguna, isi_saran)
VALUES (4, 'Tambahkan notifikasi saat status laporan berubah');

-- READ
SELECT * FROM pengguna;
SELECT * FROM laporan WHERE status = 'terkirim';
SELECT * FROM v_laporan_publik;

-- UPDATE (admin memproses laporan)
UPDATE laporan
SET status = 'sedang diproses', id_admin = 1, tanggal_update = NOW()
WHERE id_laporan = 6;

UPDATE laporan
SET status = 'selesai', tanggal_update = NOW()
WHERE id_laporan = 6;

SELECT id_laporan, status, id_admin, tanggal_update FROM laporan WHERE id_laporan = 6;

-- DELETE
DELETE FROM saran WHERE id_pengguna = 4;
DELETE FROM laporan WHERE id_laporan = 6;
DELETE FROM pengguna WHERE id_pengguna = 4;

-- Uji constraint (yang ini DITOLAK karena ON DELETE RESTRICT,
-- pengguna 1 masih punya laporan)
DELETE FROM pengguna WHERE id_pengguna = 1;

-- Uji nilai ENUM tidak valid (akan error)
INSERT INTO laporan (id_pengguna, jenis_masalah, deskripsi, lokasi)
VALUES (1, 'banjir', 'tes', 'tes');
