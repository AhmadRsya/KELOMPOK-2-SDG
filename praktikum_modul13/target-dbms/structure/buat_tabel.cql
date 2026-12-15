-- Membuat keyspace dan tabel tujuan di Cassandra
CREATE KEYSPACE IF NOT EXISTS airkita_db
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE airkita_db;

-- Partition key : id_wilayah
-- Clustering key: tanggal_lapor dan id_laporan (terbaru lebih dulu)
CREATE TABLE IF NOT EXISTS laporan_by_kelurahan (
    id_wilayah    int,
    tanggal_lapor timestamp,
    id_laporan    int,
    kelurahan     text,
    kecamatan     text,
    status        text,
    PRIMARY KEY ((id_wilayah), tanggal_lapor, id_laporan)
) WITH CLUSTERING ORDER BY (tanggal_lapor DESC, id_laporan DESC);
