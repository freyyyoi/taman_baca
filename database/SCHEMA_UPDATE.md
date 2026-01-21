# Database Schema Update - Taman Baca

## Tanggal Update: 20 Januari 2026

### Perubahan yang Dilakukan

#### 1. Tabel Baru: `kelas`
Tabel untuk menyimpan informasi kelas/tingkatan siswa.

**Struktur:**
- `id_kelas` (INT, PRIMARY KEY, AUTO_INCREMENT) - ID unik kelas
- `nama_kelas` (VARCHAR(50), NOT NULL) - Nama kelas (contoh: "1A", "2B", "3 IPA 1")
- `created_at` (TIMESTAMP) - Waktu pembuatan record
- `updated_at` (TIMESTAMP) - Waktu update terakhir

**Contoh Data:**
```sql
INSERT INTO kelas (nama_kelas) VALUES 
('1A'), ('1B'), ('2A'), ('2B'), 
('3 IPA 1'), ('3 IPA 2'), ('3 IPS 1');
```

---

#### 2. Tabel Baru: `siswa`
Tabel untuk menyimpan data lengkap siswa yang dapat meminjam buku.

**Struktur:**
- `id_siswa` (INT, PRIMARY KEY, AUTO_INCREMENT) - ID unik siswa
- `nama` (VARCHAR(100), NOT NULL) - Nama lengkap siswa
- `nipd` (VARCHAR(50), NULLABLE) - Nomor Induk Peserta Didik (opsional)
- `jk` (ENUM: 'Laki-laki', 'Perempuan', NOT NULL) - Jenis Kelamin
- `nisn` (VARCHAR(20), UNIQUE, NULLABLE) - Nomor Induk Siswa Nasional
- `tempat_lahir` (VARCHAR(100), NULLABLE) - Tempat lahir
- `tanggal_lahir` (DATE, NULLABLE) - Tanggal lahir
- `nik` (VARCHAR(20), UNIQUE, NULLABLE) - Nomor Induk Kependudukan
- `agama` (VARCHAR(20), NULLABLE) - Agama siswa
- `alamat` (TEXT, NULLABLE) - Alamat lengkap
- `rt` (VARCHAR(5), NULLABLE) - RT
- `rw` (VARCHAR(5), NULLABLE) - RW
- `tingkatan` (VARCHAR(20), NULLABLE) - Tingkatan pendidikan (SD/SMP/SMA)
- `id_kelas` (INT, FOREIGN KEY → kelas.id_kelas) - Relasi ke tabel kelas
- `tgl_masuk` (DATE, NULLABLE) - Tanggal masuk sekolah
- `created_at` (TIMESTAMP) - Waktu pembuatan record
- `updated_at` (TIMESTAMP) - Waktu update terakhir

**Constraints:**
- UNIQUE pada `nisn` dan `nik` untuk mencegah duplikasi
- FOREIGN KEY `id_kelas` → `kelas(id_kelas)` dengan ON DELETE SET NULL

**Contoh Data:**
```sql
INSERT INTO siswa (nama, nipd, jk, nisn, tempat_lahir, tanggal_lahir, nik, agama, alamat, rt, rw, tingkatan, id_kelas, tgl_masuk) 
VALUES 
('Ahmad Fauzi', '2024001', 'Laki-laki', '0051234567', 'Surabaya', '2010-05-15', '3578051505100001', 'Islam', 'Jl. Merdeka No. 10', '02', '05', 'SD', 1, '2024-07-15'),
('Siti Nurhaliza', '2024002', 'Perempuan', '0051234568', 'Sidoarjo', '2010-08-20', '3578082008100002', 'Islam', 'Jl. Pahlawan No. 25', '03', '02', 'SD', 1, '2024-07-15');
```

---

#### 3. Modifikasi Tabel: `peminjaman`
Tabel peminjaman diupdate untuk mendukung peminjaman oleh siswa.

**Field Baru:**
- `id_siswa` (INT, NULLABLE, FOREIGN KEY → siswa.id_siswa) - ID siswa jika peminjam adalah siswa terdaftar

**Cara Kerja:**
- Jika peminjam adalah **siswa terdaftar**: isi `id_siswa`, data `nama_user`, `no_telp`, dll bisa diambil dari tabel siswa
- Jika peminjam adalah **pengunjung umum**: `id_siswa` = NULL, isi manual `nama_user`, `no_telp`, dll

**Constraints:**
- FOREIGN KEY `id_siswa` → `siswa(id_siswa)` dengan ON DELETE SET NULL

**Contoh Penggunaan:**

*Peminjaman oleh Siswa:*
```sql
-- Siswa dengan id_siswa = 1 meminjam buku
INSERT INTO peminjaman (nama_user, no_telp, alamat, jenis_kelamin, id_siswa, id_buku, tanggal_pinjam, batas_pengembalian) 
VALUES 
('Ahmad Fauzi', '081234567890', 'Jl. Merdeka No. 10', 'Laki-laki', 1, 25, '2026-01-20', '2026-01-27');
```

*Peminjaman oleh Pengunjung Umum:*
```sql
-- Pengunjung umum meminjam buku (id_siswa = NULL)
INSERT INTO peminjaman (nama_user, no_telp, alamat, jenis_kelamin, id_siswa, id_buku, tanggal_pinjam, batas_pengembalian) 
VALUES 
('Budi Santoso', '082345678901', 'Jl. Kenangan No. 5', 'Laki-laki', NULL, 26, '2026-01-20', '2026-01-27');
```

---

### Relasi Antar Tabel

```
kelas (1) ←──── (N) siswa
                    ↓
                    │ (1)
                    │
                    ↓
               peminjaman (N) ───→ (1) buku
```

**Penjelasan:**
1. Satu **kelas** bisa memiliki banyak **siswa**
2. Satu **siswa** bisa melakukan banyak **peminjaman**
3. Setiap **peminjaman** terkait dengan satu **buku**

---

### Query Berguna

#### 1. Melihat Data Siswa Lengkap dengan Kelasnya
```sql
SELECT 
    s.id_siswa,
    s.nama,
    s.nisn,
    s.jk,
    k.nama_kelas,
    s.tingkatan,
    s.tgl_masuk
FROM siswa s
LEFT JOIN kelas k ON s.id_kelas = k.id_kelas
ORDER BY s.nama;
```

#### 2. Melihat Riwayat Peminjaman Siswa
```sql
SELECT 
    p.id_peminjaman,
    s.nama AS nama_siswa,
    s.nisn,
    k.nama_kelas,
    b.judul AS judul_buku,
    p.tanggal_pinjam,
    p.batas_pengembalian,
    p.status
FROM peminjaman p
INNER JOIN siswa s ON p.id_siswa = s.id_siswa
LEFT JOIN kelas k ON s.id_kelas = k.id_kelas
INNER JOIN buku b ON p.id_buku = b.id_buku
WHERE p.id_siswa IS NOT NULL
ORDER BY p.tanggal_pinjam DESC;
```

#### 3. Statistik Peminjaman per Kelas
```sql
SELECT 
    k.nama_kelas,
    COUNT(p.id_peminjaman) AS total_peminjaman,
    COUNT(DISTINCT s.id_siswa) AS jumlah_siswa_aktif
FROM kelas k
LEFT JOIN siswa s ON k.id_kelas = s.id_kelas
LEFT JOIN peminjaman p ON s.id_siswa = p.id_siswa
GROUP BY k.id_kelas, k.nama_kelas
ORDER BY total_peminjaman DESC;
```

#### 4. Siswa yang Sedang Meminjam Buku
```sql
SELECT 
    s.nama,
    s.nisn,
    k.nama_kelas,
    b.judul,
    p.tanggal_pinjam,
    p.batas_pengembalian,
    DATEDIFF(CURDATE(), p.batas_pengembalian) AS hari_terlambat
FROM peminjaman p
INNER JOIN siswa s ON p.id_siswa = s.id_siswa
LEFT JOIN kelas k ON s.id_kelas = k.id_kelas
INNER JOIN buku b ON p.id_buku = b.id_buku
WHERE p.status = 'Dipinjam'
ORDER BY p.batas_pengembalian;
```

---

### Catatan Implementasi

1. **NISN dan NIK bersifat UNIQUE** - Sistem akan mencegah duplikasi data siswa
2. **NIPD bersifat OPSIONAL** - Tidak semua sekolah menggunakan NIPD
3. **Foreign Key dengan ON DELETE SET NULL** - Jika kelas dihapus, siswa tetap ada tapi `id_kelas` menjadi NULL
4. **Backward Compatible** - Peminjaman lama (tanpa id_siswa) tetap berfungsi normal
5. **Fleksibel** - Sistem mendukung peminjaman oleh siswa terdaftar DAN pengunjung umum

---

### Langkah Selanjutnya (Rekomendasi)

1. **Buat Form Input Siswa** - Untuk pendaftaran siswa baru
2. **Modifikasi Form Peminjaman** - Tambahkan opsi untuk memilih siswa dari database
3. **Laporan Siswa** - Buat laporan aktivitas peminjaman per siswa/kelas
4. **Kartu Anggota** - Generate kartu anggota perpustakaan untuk siswa
5. **Notifikasi** - Sistem reminder untuk siswa yang bukunya hampir jatuh tempo

---

**Dibuat oleh:** Antigravity AI Assistant  
**Tanggal:** 20 Januari 2026  
**Versi Database:** tbm.sql v2.0
