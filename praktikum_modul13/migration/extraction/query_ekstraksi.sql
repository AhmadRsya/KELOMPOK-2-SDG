-- Rancangan query untuk mengambil kolom yang dimigrasikan dari MySQL.
-- JOIN dilakukan di sini karena Cassandra tidak punya JOIN.
-- Laporan 101 - 106 pada modul ini adalah data latihan yang dimasukkan
-- langsung lewat migration/loading/01_isi_data.cql.

SELECT l.id_wilayah,
       l.tanggal_lapor,
       l.id_laporan,
       w.kelurahan,
       w.kecamatan,
       l.status
FROM laporan l
JOIN wilayah w ON w.id_wilayah = l.id_wilayah
ORDER BY l.id_wilayah, l.tanggal_lapor DESC, l.id_laporan DESC
LIMIT 100;
