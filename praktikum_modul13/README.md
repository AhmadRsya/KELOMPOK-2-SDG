# Praktikum Modul 13 - Migrasi Data AirKita ke Cassandra

Fitur yang dipilih adalah riwayat laporan per kelurahan, dengan laporan terbaru tampil lebih dulu.

- **DBMS sumber:** MySQL
- **DBMS tujuan:** Apache Cassandra 5.0.9 (Wide-Column Storage), dijalankan lewat Docker
- **Tabel tujuan:** `airkita_db.laporan_by_kelurahan`
- **Data:** 6 laporan latihan di 3 kelurahan, dimasukkan langsung ke Cassandra dengan `INSERT`

## Struktur Folder

```
praktikum_modul13/
├── mysql/
│   └── source-schema-and-data/
├── migration/
│   ├── extraction/
│   ├── transformation/
│   └── loading/
├── target-dbms/
│   ├── structure/
│   ├── crud/
│   └── workload-query/
├── evidence/
│   └── screenshots/
└── README.md
```

## Kode

| Tahap | File |
|---|---|
| Skema sumber | [skema_sumber.sql](mysql/source-schema-and-data/skema_sumber.sql) |
| Ekstraksi | [query_ekstraksi.sql](migration/extraction/query_ekstraksi.sql) |
| Transformasi | [pemetaan_struktur.md](migration/transformation/pemetaan_struktur.md) |
| Struktur tabel tujuan | [buat_tabel.cql](target-dbms/structure/buat_tabel.cql) |
| Memasukkan data | [01_isi_data.cql](migration/loading/01_isi_data.cql) |
| Validasi data | [02_validasi.cql](migration/loading/02_validasi.cql) |
| CRUD | [crud.cql](target-dbms/crud/crud.cql) |
| Query workload | [workload.cql](target-dbms/workload-query/workload.cql) |

Urutan menjalankan di Cassandra: `buat_tabel.cql`, `01_isi_data.cql`, `02_validasi.cql`, `crud.cql`, lalu `workload.cql`.

## Bukti Hasil

| Pengujian | Screenshot |
|---|---|
| Validasi jumlah data | [01_validasi_jumlah.png](evidence/screenshots/01_validasi_jumlah.png) |
| Validasi isi tabel | [02_isi_tabel.png](evidence/screenshots/02_isi_tabel.png) |
| Create | [03_create.png](evidence/screenshots/03_create.png) |
| Read | [04_read.png](evidence/screenshots/04_read.png) |
| Update | [05_update.png](evidence/screenshots/05_update.png) |
| Delete | [06_delete.png](evidence/screenshots/06_delete.png) |
| Query workload | [07_workload.png](evidence/screenshots/07_workload.png) |

Query kedua pada `workload.cql` memang ditolak Cassandra karena tidak memakai partition key `id_wilayah`.
