CREATE DATABASE sistem_manajemen_karyawan;
USE sistem_manajemen_karyawan;

CREATE TABLE departemen (
    id_departemen INT AUTO_INCREMENT PRIMARY KEY,
    nama_departemen VARCHAR(100) NOT NULL
);

CREATE TABLE jabatan (
    id_jabatan INT AUTO_INCREMENT PRIMARY KEY,
    nama_jabatan VARCHAR(100) NOT NULL,
    gaji_pokok DECIMAL(12,2) NOT NULL
);

CREATE TABLE status_karyawan (
    id_status INT AUTO_INCREMENT PRIMARY KEY,
    nama_status ENUM(
        'Tetap',
        'Kontrak',
        'Magang'
    ) NOT NULL
);

CREATE TABLE jenis_tunjangan (
    id_jenis_tunjangan INT AUTO_INCREMENT PRIMARY KEY,
    nama_tunjangan VARCHAR(100) NOT NULL,
    nominal DECIMAL(12,2) NOT NULL
);

CREATE TABLE karyawan (
    id_karyawan INT AUTO_INCREMENT PRIMARY KEY,
    nama_karyawan VARCHAR(100) NOT NULL,
    jenis_kelamin ENUM('L','P'),
    tanggal_lahir DATE,
    alamat TEXT,
    no_telp VARCHAR(20),
    email VARCHAR(100),
    id_departemen INT,
    id_jabatan INT,
    id_status INT,
    FOREIGN KEY (id_departemen)
        REFERENCES departemen(id_departemen),
    FOREIGN KEY (id_jabatan)
        REFERENCES jabatan(id_jabatan),
    FOREIGN KEY (id_status)
        REFERENCES status_karyawan(id_status)
);

ALTER TABLE departemen
ADD id_manager INT NULL,
ADD CONSTRAINT fk_manager_departemen
FOREIGN KEY (id_manager)
REFERENCES karyawan(id_karyawan);

CREATE TABLE absensi (
    id_absensi INT AUTO_INCREMENT PRIMARY KEY,
    id_karyawan INT NOT NULL,
    tanggal DATE NOT NULL,
    jam_masuk TIME,
    jam_keluar TIME,
    status_kehadiran ENUM(
        'Hadir',
        'Izin',
        'Sakit',
        'Alpha'
    ),
    status_keterlambatan ENUM(
        'Tepat Waktu',
        'Terlambat'
    ),
    FOREIGN KEY (id_karyawan)
        REFERENCES karyawan(id_karyawan)
);

CREATE TABLE cuti (
    id_cuti INT AUTO_INCREMENT PRIMARY KEY,
    id_karyawan INT NOT NULL,
    tanggal_mulai DATE,
    tanggal_selesai DATE,
    alasan TEXT,
    status_cuti ENUM(
        'Menunggu',
        'Disetujui',
        'Ditolak'
    ),
    FOREIGN KEY (id_karyawan)
        REFERENCES karyawan(id_karyawan)
);

CREATE TABLE lembur (
    id_lembur INT AUTO_INCREMENT PRIMARY KEY,
    id_karyawan INT NOT NULL,
    tanggal DATE,
    jam_mulai TIME,
    jam_selesai TIME,
    total_jam DECIMAL(5,2),
    upah_per_jam DECIMAL(12,2),
    total_upah DECIMAL(12,2),
    keterangan TEXT,
    FOREIGN KEY (id_karyawan)
        REFERENCES karyawan(id_karyawan)
);

CREATE TABLE tunjangan_karyawan (
    id_tunjangan_karyawan INT AUTO_INCREMENT PRIMARY KEY,
    id_karyawan INT NOT NULL,
    id_jenis_tunjangan INT NOT NULL,
    FOREIGN KEY (id_karyawan)
        REFERENCES karyawan(id_karyawan),
    FOREIGN KEY (id_jenis_tunjangan)
        REFERENCES jenis_tunjangan(id_jenis_tunjangan)
);

CREATE TABLE penggajian (
    id_penggajian INT AUTO_INCREMENT PRIMARY KEY,
    id_karyawan INT NOT NULL,
    bulan INT NOT NULL,
    tahun YEAR NOT NULL,
    gaji_pokok DECIMAL(12,2) NOT NULL,
    total_tunjangan DECIMAL(12,2) DEFAULT 0,
    total_lembur DECIMAL(12,2) DEFAULT 0,
    total_gaji DECIMAL(12,2) NOT NULL,
    status_pembayaran ENUM(
        'Belum Dibayar',
        'Sudah Dibayar'
    ) DEFAULT 'Belum Dibayar',
    tanggal_pembayaran DATE,
    FOREIGN KEY (id_karyawan)
        REFERENCES karyawan(id_karyawan)
);

INSERT INTO status_karyawan (nama_status) VALUES
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak'),
('Magang'),
('Tetap'),
('Kontrak');

INSERT INTO departemen (nama_departemen) VALUES
('Teknologi Informasi'),
('Sumber Daya Manusia'),
('Keuangan'),
('Pemasaran'),
('Produksi'),
('Logistik'),
('Pembelian'),
('Quality Control'),
('Customer Service'),
('Legal'),
('Research & Development'),
('Operasional'),
('Audit Internal'),
('Public Relation'),
('Administrasi'),
('Perencanaan'),
('Teknik'),
('Keamanan'),
('Gudang'),
('Direksi');

INSERT INTO jabatan (nama_jabatan, gaji_pokok) VALUES
('Staff IT',5000000),
('Senior Staff IT',6500000),
('Manager IT',9000000),
('Staff HRD',4500000),
('Manager HRD',8500000),
('Staff Keuangan',5000000),
('Manager Keuangan',9000000),
('Staff Marketing',4500000),
('Manager Marketing',8500000),
('Supervisor Produksi',7000000),
('Operator Produksi',4000000),
('Staff Logistik',4500000),
('Manager Logistik',8000000),
('Staff Legal',5500000),
('Manager Legal',9500000),
('Customer Service',4000000),
('Supervisor CS',6500000),
('Staff Administrasi',4000000),
('Kepala Gudang',7000000),
('Direktur Operasional',15000000);

INSERT INTO jenis_tunjangan (nama_tunjangan, nominal) VALUES
('Transport',300000),
('Makan',500000),
('Kesehatan',750000),
('Komunikasi',250000),
('Jabatan',1000000),
('Kehadiran',400000),
('Kinerja',800000),
('Shift Malam',600000),
('Lembur Tetap',350000),
('Anak',500000),
('Istri/Suami',400000),
('Risiko Kerja',700000),
('Perjalanan Dinas',900000),
('Internet',200000),
('BBM',450000),
('Hari Raya',1500000),
('Pendidikan',600000),
('Perumahan',1200000),
('Transport Premium',700000),
('Bonus Tahunan',2000000);

INSERT INTO karyawan
(nama_karyawan, jenis_kelamin, tanggal_lahir, alamat, no_telp, email,
 id_departemen, id_jabatan, id_status)
VALUES
('Budi Santoso','L','1995-02-10','Malang','081111111001','budi@company.com',1,1,1),
('Andi Pratama','L','1994-03-15','Surabaya','081111111002','andi@company.com',2,2,2),
('Siti Rahma','P','1996-05-20','Malang','081111111003','siti@company.com',3,3,3),
('Dewi Lestari','P','1997-07-18','Blitar','081111111004','dewi@company.com',4,4,1),
('Rizky Hidayat','L','1993-09-11','Kediri','081111111005','rizky@company.com',5,5,2),
('Agus Saputra','L','1990-11-12','Jombang','081111111006','agus@company.com',6,6,3),
('Nina Marlina','P','1998-01-25','Mojokerto','081111111007','nina@company.com',7,7,1),
('Rudi Hartono','L','1992-04-14','Pasuruan','081111111008','rudi@company.com',8,8,2),
('Fitri Ayu','P','1999-06-30','Malang','081111111009','fitri@company.com',9,9,3),
('Yoga Prasetyo','L','1991-08-22','Surabaya','081111111010','yoga@company.com',10,10,1),
('Fajar Nugroho','L','1995-12-01','Malang','081111111011','fajar@company.com',11,11,2),
('Indah Sari','P','1996-02-08','Kediri','081111111012','indah@company.com',12,12,3),
('Arif Setiawan','L','1993-03-21','Blitar','081111111013','arif@company.com',13,13,1),
('Linda Puspita','P','1997-05-17','Jombang','081111111014','linda@company.com',14,14,2),
('Bayu Wijaya','L','1990-07-28','Madiun','081111111015','bayu@company.com',15,15,3),
('Rina Oktavia','P','1998-10-03','Ngawi','081111111016','rina@company.com',16,16,1),
('Eko Saputro','L','1992-01-09','Malang','081111111017','eko@company.com',17,17,2),
('Maya Sari','P','1995-04-12','Surabaya','081111111018','maya@company.com',18,18,3),
('Doni Firmansyah','L','1994-06-16','Pasuruan','081111111019','doni@company.com',19,19,1),
('Tia Permata','P','1999-09-20','Kediri','081111111020','tia@company.com',20,20,2);

UPDATE departemen SET id_manager = 1 WHERE id_departemen = 1;
UPDATE departemen SET id_manager = 2 WHERE id_departemen = 2;
UPDATE departemen SET id_manager = 3 WHERE id_departemen = 3;
UPDATE departemen SET id_manager = 4 WHERE id_departemen = 4;
UPDATE departemen SET id_manager = 5 WHERE id_departemen = 5;
UPDATE departemen SET id_manager = 6 WHERE id_departemen = 6;
UPDATE departemen SET id_manager = 7 WHERE id_departemen = 7;
UPDATE departemen SET id_manager = 8 WHERE id_departemen = 8;
UPDATE departemen SET id_manager = 9 WHERE id_departemen = 9;
UPDATE departemen SET id_manager = 10 WHERE id_departemen = 10;
UPDATE departemen SET id_manager = 11 WHERE id_departemen = 11;
UPDATE departemen SET id_manager = 12 WHERE id_departemen = 12;
UPDATE departemen SET id_manager = 13 WHERE id_departemen = 13;
UPDATE departemen SET id_manager = 14 WHERE id_departemen = 14;
UPDATE departemen SET id_manager = 15 WHERE id_departemen = 15;
UPDATE departemen SET id_manager = 16 WHERE id_departemen = 16;
UPDATE departemen SET id_manager = 17 WHERE id_departemen = 17;
UPDATE departemen SET id_manager = 18 WHERE id_departemen = 18;
UPDATE departemen SET id_manager = 19 WHERE id_departemen = 19;
UPDATE departemen SET id_manager = 20 WHERE id_departemen = 20;

INSERT INTO absensi
(id_karyawan, tanggal, jam_masuk, jam_keluar, status_kehadiran, status_keterlambatan)
VALUES
(1,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(2,'2026-06-01','08:15:00','17:00:00','Hadir','Terlambat'),
(3,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(4,'2026-06-01','08:25:00','17:00:00','Hadir','Terlambat'),
(5,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(6,'2026-06-01','00:00:00','00:00:00','Sakit','Tepat Waktu'),
(7,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(8,'2026-06-01','08:10:00','17:00:00','Hadir','Terlambat'),
(9,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(10,'2026-06-01','00:00:00','00:00:00','Izin','Tepat Waktu'),
(11,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(12,'2026-06-01','08:20:00','17:00:00','Hadir','Terlambat'),
(13,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(14,'2026-06-01','08:30:00','17:00:00','Hadir','Terlambat'),
(15,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(16,'2026-06-01','08:05:00','17:00:00','Hadir','Terlambat'),
(17,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(18,'2026-06-01','00:00:00','00:00:00','Izin','Tepat Waktu'),
(19,'2026-06-01','08:00:00','17:00:00','Hadir','Tepat Waktu'),
(20,'2026-06-01','08:12:00','17:00:00','Hadir','Terlambat');

INSERT INTO cuti
(id_karyawan, tanggal_mulai, tanggal_selesai, alasan, status_cuti)
VALUES
(1,'2026-07-01','2026-07-03','Liburan keluarga','Disetujui'),
(2,'2026-07-05','2026-07-06','Keperluan pribadi','Menunggu'),
(3,'2026-07-10','2026-07-12','Pernikahan saudara','Disetujui'),
(4,'2026-07-15','2026-07-16','Acara keluarga','Ditolak'),
(5,'2026-07-18','2026-07-20','Liburan','Disetujui'),
(6,'2026-07-21','2026-07-22','Keperluan mendadak','Menunggu'),
(7,'2026-07-25','2026-07-27','Liburan','Disetujui'),
(8,'2026-07-28','2026-07-29','Urusan rumah','Disetujui'),
(9,'2026-08-01','2026-08-03','Liburan','Menunggu'),
(10,'2026-08-04','2026-08-05','Keluarga sakit','Disetujui'),
(11,'2026-08-06','2026-08-08','Acara keluarga','Disetujui'),
(12,'2026-08-10','2026-08-11','Keperluan pribadi','Menunggu'),
(13,'2026-08-12','2026-08-14','Liburan','Disetujui'),
(14,'2026-08-15','2026-08-16','Acara keluarga','Ditolak'),
(15,'2026-08-17','2026-08-19','Liburan','Disetujui'),
(16,'2026-08-20','2026-08-21','Keperluan pribadi','Menunggu'),
(17,'2026-08-22','2026-08-24','Pernikahan','Disetujui'),
(18,'2026-08-25','2026-08-26','Liburan','Disetujui'),
(19,'2026-08-27','2026-08-29','Acara keluarga','Menunggu'),
(20,'2026-08-30','2026-08-31','Keperluan pribadi','Disetujui');

INSERT INTO lembur
(id_karyawan, tanggal, jam_mulai, jam_selesai, total_jam, upah_per_jam, total_upah, keterangan)
VALUES
(1,'2026-06-01','18:00:00','21:00:00',3,50000,150000,'Deploy aplikasi'),
(2,'2026-06-01','18:00:00','22:00:00',4,50000,200000,'Maintenance server'),
(3,'2026-06-02','18:00:00','20:00:00',2,50000,100000,'Laporan bulanan'),
(4,'2026-06-02','18:00:00','21:00:00',3,50000,150000,'Rekrutmen'),
(5,'2026-06-03','18:00:00','22:00:00',4,50000,200000,'Audit data'),
(6,'2026-06-03','18:00:00','20:00:00',2,50000,100000,'Stock opname'),
(7,'2026-06-04','18:00:00','21:00:00',3,50000,150000,'Perbaikan sistem'),
(8,'2026-06-04','18:00:00','22:00:00',4,50000,200000,'Promosi produk'),
(9,'2026-06-05','18:00:00','20:00:00',2,50000,100000,'Input data'),
(10,'2026-06-05','18:00:00','21:00:00',3,50000,150000,'Layanan pelanggan'),
(11,'2026-06-06','18:00:00','22:00:00',4,50000,200000,'Testing aplikasi'),
(12,'2026-06-06','18:00:00','20:00:00',2,50000,100000,'Dokumentasi'),
(13,'2026-06-07','18:00:00','21:00:00',3,50000,150000,'Kontrak hukum'),
(14,'2026-06-07','18:00:00','22:00:00',4,50000,200000,'Meeting klien'),
(15,'2026-06-08','18:00:00','20:00:00',2,50000,100000,'Monitoring'),
(16,'2026-06-08','18:00:00','21:00:00',3,50000,150000,'Arsip dokumen'),
(17,'2026-06-09','18:00:00','22:00:00',4,50000,200000,'Perbaikan gudang'),
(18,'2026-06-09','18:00:00','20:00:00',2,50000,100000,'Administrasi'),
(19,'2026-06-10','18:00:00','21:00:00',3,50000,150000,'Stock checking'),
(20,'2026-06-10','18:00:00','22:00:00',4,50000,200000,'Evaluasi operasional');

INSERT INTO tunjangan_karyawan
(id_karyawan, id_jenis_tunjangan)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),
(11,11),
(12,12),
(13,13),
(14,14),
(15,15),
(16,16),
(17,17),
(18,18),
(19,19),
(20,20);

INSERT INTO penggajian
(id_karyawan, bulan, tahun, gaji_pokok, total_tunjangan, total_lembur, total_gaji, status_pembayaran, tanggal_pembayaran)
VALUES
(1,6,2026,5000000,300000,150000,5450000,'Sudah Dibayar','2026-06-30'),
(2,6,2026,6500000,500000,200000,7200000,'Sudah Dibayar','2026-06-30'),
(3,6,2026,9000000,750000,100000,9850000,'Sudah Dibayar','2026-06-30'),
(4,6,2026,4500000,250000,150000,4900000,'Sudah Dibayar','2026-06-30'),
(5,6,2026,8500000,1000000,200000,9700000,'Sudah Dibayar','2026-06-30'),
(6,6,2026,5000000,400000,100000,5500000,'Sudah Dibayar','2026-06-30'),
(7,6,2026,9000000,800000,150000,9950000,'Sudah Dibayar','2026-06-30'),
(8,6,2026,4500000,600000,200000,5300000,'Sudah Dibayar','2026-06-30'),
(9,6,2026,8500000,350000,100000,8950000,'Sudah Dibayar','2026-06-30'),
(10,6,2026,7000000,500000,150000,7650000,'Sudah Dibayar','2026-06-30'),
(11,6,2026,4000000,400000,200000,4600000,'Belum Dibayar',NULL),
(12,6,2026,4500000,700000,100000,5300000,'Belum Dibayar',NULL),
(13,6,2026,8000000,900000,150000,9050000,'Belum Dibayar',NULL),
(14,6,2026,5500000,200000,200000,5900000,'Belum Dibayar',NULL),
(15,6,2026,9500000,450000,100000,10050000,'Belum Dibayar',NULL),
(16,6,2026,4000000,1500000,150000,5650000,'Belum Dibayar',NULL),
(17,6,2026,6500000,600000,200000,7300000,'Belum Dibayar',NULL),
(18,6,2026,4000000,1200000,100000,5300000,'Belum Dibayar',NULL),
(19,6,2026,7000000,700000,150000,7850000,'Belum Dibayar',NULL),
(20,6,2026,15000000,2000000,200000,17200000,'Belum Dibayar',NULL);