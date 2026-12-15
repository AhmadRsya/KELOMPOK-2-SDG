-- Memasukkan 6 laporan latihan (101 - 106)
-- Nama kelurahan dan kecamatan ditulis di tiap baris (denormalisasi)
USE airkita_db;

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (26, '2026-11-02 08:10:00+0000', 101, 'Pandean', 'Taman', 'terkirim');

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (20, '2026-11-02 09:20:00+0000', 102, 'Demangan', 'Taman', 'selesai');

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (26, '2026-11-03 10:05:00+0000', 103, 'Pandean', 'Taman', 'sedang diproses');

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (1, '2026-10-29 07:45:00+0000', 104, 'Kanigoro', 'Kartoharjo', 'selesai');

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (26, '2026-11-05 15:30:00+0000', 105, 'Pandean', 'Taman', 'terkirim');

INSERT INTO laporan_by_kelurahan (id_wilayah, tanggal_lapor, id_laporan, kelurahan, kecamatan, status)
VALUES (20, '2026-11-06 11:00:00+0000', 106, 'Demangan', 'Taman', 'ditolak');
