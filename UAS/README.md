# UAS Praktikum Basis Data - AirKita

AirKita adalah aplikasi pelaporan masalah air bersih dan lingkungan di Madiun.

- **DBMS asal:** MySQL 8.4.3
- **DBMS tujuan:** Apache Cassandra 5.0.9 (Docker)
- **Proses bisnis yang dibahas:** pelaporan masalah air

## Bagian A - Identifikasi Kebutuhan dan Rancangan Struktur Data

### A1. Alur Proses Bisnis dan Kebutuhan Data

1. Pengguna mengirim laporan berisi jenis masalah, deskripsi, lokasi, dan foto jika ada.
2. Sistem menyimpan laporan dengan status awal `terkirim`.
3. Admin menangani laporan dan mengubah statusnya menjadi `sedang diproses`.
4. Setelah masalah tuntas, admin mengubah status menjadi `selesai`.

**Aktor:** pengguna (pelapor) dan admin.

**Data yang dicatat:** pelapor, jenis masalah, deskripsi, lokasi, foto, status, tanggal lapor, tanggal update, dan admin yang menangani.

**Aturan bisnis:**

1. Laporan harus dibuat oleh pengguna yang terdaftar.
2. Jenis masalah dan status hanya boleh diisi dari pilihan yang ditentukan.
3. Pengguna yang masih memiliki laporan tidak dapat dihapus.

### A2. Struktur Tabel dan Relasi

| Tabel | Primary key | Foreign key |
|---|---|---|
| `pengguna` | `id_pengguna` | - |
| `admin` | `id_admin` | - |
| `laporan` | `id_laporan` | `id_pengguna`, `id_admin` |

**Alasan pemilihan key:**

- ID dipakai sebagai primary key karena nama bisa sama, sedangkan ID selalu unik.
- `laporan.id_pengguna` menunjukkan pelapor. Satu pengguna bisa membuat banyak laporan (1:N).
- `laporan.id_admin` menunjukkan admin yang menangani. Kolom ini boleh `NULL` karena laporan baru belum ditangani.

**Alasan pemilihan tipe data:**

| Kolom | Tipe | Alasan |
|---|---|---|
| `jenis_masalah`, `status` | `ENUM` | Membatasi isi pada pilihan yang valid |
| `deskripsi` | `TEXT` | Panjang penjelasan tidak tentu |
| `lokasi`, `foto` | `VARCHAR(255)` | Teks pendek; foto disimpan sebagai path file |
| `tanggal_lapor`, `tanggal_update` | `DATETIME` | Menyimpan tanggal dan jam |

Skrip: [mysql/A2_struktur.sql](mysql/A2_struktur.sql)

![Struktur tabel MySQL](screenshot/A2_mysql_struktur.png)

### A3. Pemetaan Skema dan Penyesuaian Rancangan

| MySQL | Cassandra | Penyesuaian |
|---|---|---|
| `VARCHAR`, `TEXT`, `ENUM` | `text` | Pilihan `ENUM` divalidasi oleh aplikasi |
| `DATETIME` | `timestamp` | - |
| `AUTO_INCREMENT` | `int` | ID ditentukan saat data dimasukkan |
| Foreign key | Tidak ada | Keberadaan data dicek sebelum `INSERT` |
| `JOIN` | Tidak ada | `nama_pengguna` disalin ke tabel yang membutuhkannya |
| 1 tabel `laporan` | 4 tabel | Satu tabel untuk tiap pola query |

Tabel laporan di Cassandra:

| Tabel | Partition key | Clustering key | Kegunaan |
|---|---|---|---|
| `laporan` | `id_laporan` | - | Mencari satu laporan |
| `laporan_by_jenis` | `jenis_masalah` | `tanggal_lapor`, `id_laporan` | Laporan per jenis masalah |
| `laporan_by_pengguna` | `id_pengguna` | `tanggal_lapor`, `id_laporan` | Riwayat laporan pengguna |
| `laporan_by_status` | `status` | `tanggal_lapor`, `id_laporan` | Laporan per status |

Skrip: [cassandra/A3_struktur.cql](cassandra/A3_struktur.cql)

![Struktur tabel Cassandra](screenshot/A3_cassandra_struktur.png)

## Bagian B - Operasi CRUD

### B1. SELECT dengan Relasi dan Filter

**MySQL:** menggabungkan `laporan` dan `pengguna` dengan `JOIN`, lalu menyaring jenis masalah `air keruh`.

Skrip: [mysql/B1_select.sql](mysql/B1_select.sql)

![SELECT MySQL](screenshot/B1_mysql_select.png)

**Cassandra:** membaca `laporan_by_jenis`. Nama pengguna sudah tersimpan di tabel itu, jadi tidak perlu `JOIN`. Hasilnya sama, yaitu laporan 1 dan 4.

Skrip: [cassandra/B1_select.cql](cassandra/B1_select.cql)

![SELECT Cassandra](screenshot/B1_cassandra_select.png)

### B2. INSERT dan Validasi Relasi

**MySQL:** laporan 99 ditambahkan untuk pengguna 1, dan `total_laporan` ikut dinaikkan dalam satu transaksi.

Skrip: [mysql/B2_insert.sql](mysql/B2_insert.sql)

![INSERT MySQL](screenshot/B2_mysql_insert.png)

**Uji foreign key:** laporan untuk pengguna 999 sengaja dimasukkan. Pengguna itu tidak ada, sehingga MySQL menolaknya dengan `ERROR 1452`.

Skrip: [mysql/B2_validasi_fk.sql](mysql/B2_validasi_fk.sql)

![Validasi foreign key](screenshot/B2_mysql_validasi_fk.png)

**Cassandra:** pengguna dicek lebih dulu karena tidak ada foreign key. Setelah itu data dimasukkan ke empat tabel laporan dengan `BATCH`.

Skrip: [cassandra/B2_insert.cql](cassandra/B2_insert.cql)

![INSERT Cassandra](screenshot/B2_cassandra_insert.png)

### B3. UPDATE dan DELETE Terkendali

**MySQL - UPDATE:** status laporan 99 diubah berdasarkan primary key.

Skrip: [mysql/B3_update.sql](mysql/B3_update.sql)

![UPDATE MySQL](screenshot/B3_mysql_update.png)

**MySQL - DELETE:** laporan 99 dihapus dan `total_laporan` dikembalikan dalam satu transaksi.

Skrip: [mysql/B3_delete.sql](mysql/B3_delete.sql)

![DELETE MySQL](screenshot/B3_mysql_delete.png)

**Cassandra - UPDATE:** `status` adalah partition key di `laporan_by_status` sehingga tidak bisa di-`UPDATE`. Baris lama dihapus, lalu dimasukkan lagi dengan status baru.

Skrip: [cassandra/B3_update.cql](cassandra/B3_update.cql)

![UPDATE Cassandra](screenshot/B3_cassandra_update.png)

**Cassandra - DELETE:** laporan 99 dihapus dari keempat tabel agar datanya tetap konsisten.

Skrip: [cassandra/B3_delete.cql](cassandra/B3_delete.cql)

![DELETE Cassandra](screenshot/B3_cassandra_delete.png)

## Cara Menjalankan

Jalankan dari folder `UAS` melalui Command Prompt, dengan urutan B1, B2, lalu B3:

```
mysql -u root -p -t -v airkita < mysql\B1_select.sql
docker exec -i cassandra cqlsh -k airkita < cassandra\B1_select.cql
```
