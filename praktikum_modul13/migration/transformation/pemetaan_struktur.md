# Pemetaan Struktur Data

| Komponen | MySQL | Cassandra | Transformasi |
|---|---|---|---|
| Tabel 1 | `laporan` | `laporan_by_kelurahan` | Satu laporan menjadi satu baris |
| Tabel 2 | `wilayah` | Kolom `kelurahan` dan `kecamatan` | Ditulis ulang di tiap baris (denormalisasi) |
| Tanggal | `tanggal_lapor DATETIME` | `tanggal_lapor timestamp` | Ditulis dengan zona `+0000` |
| Status | `status ENUM` | `status text` | Tipe diubah menjadi teks |
| Primary key | `id_laporan` | `((id_wilayah), tanggal_lapor, id_laporan)` | `id_wilayah` menjadi partition key, sisanya clustering key |
| Relasi | Foreign key `laporan.id_wilayah` | Tidak ada | Nilai wilayah tertanam di tiap baris |

**Tidak dimigrasikan:** kolom `id_pengguna` dan `id_jenis`, serta tabel lain seperti pengguna, admin, artikel, dan saran.
