DESCRIBE TABLES;

SELECT table_name, column_name, kind, type
FROM system_schema.columns
WHERE keyspace_name = 'airkita'
AND table_name IN ('laporan', 'laporan_by_jenis', 'laporan_by_pengguna', 'laporan_by_status');
