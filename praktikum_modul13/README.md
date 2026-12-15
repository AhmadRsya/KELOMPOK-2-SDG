# Praktikum Modul 13 - Migrasi Data AirKita ke Cassandra

Fitur yang dipilih adalah riwayat laporan per kelurahan, dengan laporan terbaru tampil lebih dulu.

- **DBMS sumber:** MySQL
- **DBMS tujuan:** Apache Cassandra 5.0.9 (Wide-Column Storage), dijalankan lewat Docker
- **Tabel tujuan:** `airkita_db.laporan_by_kelurahan`
- **Data:** 6 laporan latihan di 3 kelurahan

## Isi Folder

| Folder | Isi |
|---|---|
| [modul13](modul13) | Kode CQL |
| [screenshot](screenshot) | Bukti hasil pengujian |

## Kode dan Bukti

| Tahap | Kode | Screenshot |
|---|---|---|
| Membuat keyspace dan tabel | [01_buat_tabel.cql](modul13/01_buat_tabel.cql) | - |
| Memasukkan data | [02_isi_data.cql](modul13/02_isi_data.cql) | - |
| Validasi jumlah data | [03_validasi.cql](modul13/03_validasi.cql) | [01_validasi_jumlah.png](screenshot/01_validasi_jumlah.png) |
| Validasi isi tabel | [03_validasi.cql](modul13/03_validasi.cql) | [02_isi_tabel.png](screenshot/02_isi_tabel.png) |
| Create | [04_crud.cql](modul13/04_crud.cql) | [03_create.png](screenshot/03_create.png) |
| Read | [04_crud.cql](modul13/04_crud.cql) | [04_read.png](screenshot/04_read.png) |
| Update | [04_crud.cql](modul13/04_crud.cql) | [05_update.png](screenshot/05_update.png) |
| Delete | [04_crud.cql](modul13/04_crud.cql) | [06_delete.png](screenshot/06_delete.png) |
| Query workload | [05_workload.cql](modul13/05_workload.cql) | [07_workload.png](screenshot/07_workload.png) |

Query kedua pada `05_workload.cql` memang ditolak Cassandra karena tidak memakai partition key `id_wilayah`.
