# 📚 Taman Baca - Sistem Manajemen Perpustakaan

Aplikasi web untuk mengelola perpustakaan atau taman baca dengan fitur peminjaman buku, pencatatan pengunjung, dan manajemen koleksi buku.

## ✨ Fitur Utama

### 🌐 Halaman Publik
- **Beranda** - Tampilan utama website taman baca
- **Koleksi Buku** - Katalog buku yang tersedia untuk dipinjam
- **Peminjaman** - Form pengajuan peminjaman buku
- **Pengunjung** - Registrasi kunjungan ke taman baca

### 🔐 Panel Admin
- **Dashboard** - Statistik dan overview sistem
- **Manajemen Buku** - CRUD (Create, Read, Update, Delete) data buku
- **Manajemen Peminjaman** - Kelola peminjaman, pengembalian, dan denda
- **Manajemen Pengunjung** - Kelola data pengunjung taman baca

### 💰 Sistem Denda
- Perhitungan denda otomatis untuk keterlambatan pengembalian
- Pembayaran denda
- Riwayat pembayaran denda

## 🛠️ Teknologi yang Digunakan

- **Framework**: Laravel 12
- **PHP**: ^8.2
- **Database**: SQLite (default) / MySQL / PostgreSQL
- **Frontend**: 
  - Vite ^7.0.7
  - TailwindCSS ^4.0.0
  - Axios ^1.11.0
- **Queue**: Database
- **Cache**: Database
- **Session**: Database

## 📋 Persyaratan Sistem

- PHP >= 8.2
- Composer
- Node.js & NPM
- SQLite / MySQL / PostgreSQL (opsional)

## 🚀 Instalasi

### 1. Clone Repository
```bash
git clone <repository-url>
cd taman_baca
```

### 2. Install Dependencies
```bash
composer install
npm install
```

### 3. Konfigurasi Environment
```bash
# Copy file .env.example ke .env
copy .env.example .env

# Generate application key
php artisan key:generate
```

### 4. Konfigurasi Database
Edit file `.env` sesuai kebutuhan:

**Untuk SQLite (Default):**
```env
DB_CONNECTION=sqlite
```

**Untuk MySQL:**
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=taman_baca
DB_USERNAME=root
DB_PASSWORD=
```

### 5. Migrasi Database
```bash
# Buat file database SQLite (jika menggunakan SQLite)
type nul > database\database.sqlite

# Jalankan migrasi
php artisan migrate
```

### 6. Build Assets
```bash
npm run build
```

## 🎯 Menjalankan Aplikasi

### Mode Development (Recommended)
Jalankan semua service sekaligus (server, queue, logs, vite):
```bash
composer dev
```

Atau jalankan secara terpisah:

**Terminal 1 - Laravel Server:**
```bash
php artisan serve
```

**Terminal 2 - Queue Worker:**
```bash
php artisan queue:listen --tries=1
```

**Terminal 3 - Logs:**
```bash
php artisan pail
```

**Terminal 4 - Vite Dev Server:**
```bash
npm run dev
```

### Mode Production
```bash
npm run build
php artisan serve
```

Aplikasi akan berjalan di: `http://localhost:8000`

## 👤 Akun Default

Setelah instalasi, Anda perlu membuat akun admin secara manual atau melalui seeder.

## 📁 Struktur Project

```
taman_baca/
├── app/
│   ├── Http/
│   │   └── Controllers/
│   │       ├── admin/          # Controller untuk admin panel
│   │       │   ├── DashboardController.php
│   │       │   ├── BukuController.php
│   │       │   ├── PeminjamanController.php
│   │       │   └── PengunjungController.php
│   │       ├── front/          # Controller untuk halaman publik
│   │       │   ├── HomeController.php
│   │       │   ├── KoleksiController.php
│   │       │   ├── PeminjamanController.php
│   │       │   └── PengunjungController.php
│   │       └── LoginController.php
│   ├── Models/
│   │   ├── Admin.php
│   │   ├── Buku.php
│   │   ├── Kategori.php
│   │   ├── Peminjaman.php
│   │   ├── Pengunjung.php
│   │   ├── RiwayatDenda.php
│   │   └── StatistikBuku.php
│   └── Providers/
├── database/
│   ├── migrations/
│   └── seeders/
├── public/
├── resources/
│   ├── css/
│   ├── js/
│   └── views/
├── routes/
│   ├── web.php              # Routing aplikasi
│   └── console.php
└── storage/
```

## 🔗 Routing

### Halaman Publik
- `GET /` - Beranda
- `GET /koleksi` - Katalog buku
- `GET /peminjaman` - Form peminjaman
- `POST /peminjaman` - Submit peminjaman
- `GET /pengunjung` - Form pengunjung
- `POST /pengunjung` - Submit pengunjung
- `GET /login` - Halaman login
- `POST /login` - Proses login
- `POST /logout` - Logout

### Panel Admin (Memerlukan Autentikasi)
- `GET /admin` - Dashboard admin
- `GET /admin/buku` - Daftar buku
- `POST /admin/buku` - Tambah buku
- `PUT /admin/buku/{id}` - Update buku
- `DELETE /admin/buku/{id}` - Hapus buku
- `GET /admin/peminjaman` - Daftar peminjaman
- `GET /admin/peminjaman/kembalikan/{id}` - Kembalikan buku
- `GET /admin/peminjaman/pelunasan-dan-kembalikan/{id}` - Pelunasan & kembalikan
- `POST /admin/peminjaman/bayar-denda/{id}` - Bayar denda
- `DELETE /admin/peminjaman/hapus/{id}` - Hapus peminjaman
- `GET /admin/pengunjung` - Daftar pengunjung
- `DELETE /admin/pengunjung/{id}` - Hapus pengunjung

## 🧪 Testing

```bash
composer test
```

## 📝 Catatan Pengembangan

- Aplikasi menggunakan **SQLite** sebagai database default untuk kemudahan development
- Queue dan cache menggunakan **database driver**
- Session disimpan di **database** dengan lifetime 120 menit
- Mail driver menggunakan **log** untuk development

## 📄 Lisensi

Project ini menggunakan lisensi MIT.

## 📞 Kontak & Support

Jika ada pertanyaan atau butuh bantuan, silakan buat issue di repository ini.

---

**Dibuat dengan ❤️ menggunakan Laravel**
