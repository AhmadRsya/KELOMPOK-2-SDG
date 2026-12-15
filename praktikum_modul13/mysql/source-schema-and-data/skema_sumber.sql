-- Cuplikan skema sumber AirKita di MySQL.
-- Hanya tabel wilayah dan laporan yang dipakai pada modul 13.
-- Sebagian kolom laporan (misalnya koordinat dan prioritas) serta foreign
-- key ke pengguna, jenis_masalah, dan admin tidak ditampilkan karena
-- tidak ikut dimigrasikan.

CREATE TABLE wilayah (
    id_wilayah SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    kota       VARCHAR(50)       NOT NULL DEFAULT 'Kota Madiun',
    kecamatan  VARCHAR(50)       NOT NULL,
    kelurahan  VARCHAR(50)       NOT NULL,
    PRIMARY KEY (id_wilayah),
    UNIQUE KEY uq_wilayah (kota, kecamatan, kelurahan)
) ENGINE=InnoDB;

CREATE TABLE laporan (
    id_laporan    INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    id_pengguna   INT UNSIGNED      NOT NULL,
    id_jenis      TINYINT UNSIGNED  NOT NULL,
    id_wilayah    SMALLINT UNSIGNED NOT NULL,
    deskripsi     TEXT              NOT NULL,
    lokasi        VARCHAR(255)      NOT NULL,
    status        ENUM('terkirim','sedang diproses','selesai','ditolak')
                                    NOT NULL DEFAULT 'terkirim',
    tanggal_lapor DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_laporan),
    CONSTRAINT fk_laporan_wilayah FOREIGN KEY (id_wilayah)
        REFERENCES wilayah (id_wilayah) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Kelurahan yang dipakai pada data latihan
INSERT INTO wilayah (id_wilayah, kecamatan, kelurahan) VALUES
    (1,  'Kartoharjo', 'Kanigoro'),
    (20, 'Taman',      'Demangan'),
    (26, 'Taman',      'Pandean');
