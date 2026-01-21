# Database Taman Baca - Documentation

## 📁 File Structure

```
database/
├── tbm.sql                          # Full database schema with all tables
├── migration_add_siswa_kelas.sql    # Migration script for existing databases
└── SCHEMA_UPDATE.md                 # Detailed documentation of changes
```

## 🗄️ Database Overview

**Database Name:** `tbm` (Taman Baca)  
**Character Set:** utf8mb4  
**Collation:** utf8mb4_0900_ai_ci

## 📊 Tables

### Core Tables
1. **buku** - Book catalog with cover, title, author, ISBN, stock, etc.
2. **kategori** - Book categories (Edukasi, Novel, Komik, Referensi Umum)
3. **peminjaman** - Borrowing transactions (supports both students and general visitors)
4. **pengunjung** - Visitor registration
5. **riwayat_denda** - Fine payment history
6. **statistik_buku** - Book statistics (borrowed, returned, fines)

### Student Management Tables (NEW)
7. **kelas** - Class/grade information
8. **siswa** - Student data with complete personal information

### System Tables
9. **user** - Admin users
10. **users** - Laravel authentication users
11. **cache** - Application cache
12. **cache_locks** - Cache locks
13. **jobs** - Queue jobs
14. **job_batches** - Job batches
15. **failed_jobs** - Failed queue jobs
16. **migrations** - Laravel migrations
17. **password_reset_tokens** - Password reset tokens

## 🚀 Quick Start

### Option 1: Fresh Installation
```bash
# Import the complete database
mysql -u root -p tbm < tbm.sql
```

### Option 2: Update Existing Database
```bash
# Run migration script to add student tables
mysql -u root -p tbm < migration_add_siswa_kelas.sql
```

## 📝 Key Features

### Student Management
- ✅ Complete student information (NISN, NIK, NIPD)
- ✅ Class assignment and management
- ✅ Student borrowing tracking
- ✅ Unique constraints on NISN and NIK

### Borrowing System
- ✅ Support for both students and general visitors
- ✅ Automatic stock management
- ✅ Fine calculation
- ✅ Borrowing statistics

### Data Integrity
- ✅ Foreign key constraints
- ✅ Cascade delete/update
- ✅ Unique constraints
- ✅ Automatic timestamps

## 🔗 Table Relationships

```
kelas (1) ←──── (N) siswa
                    ↓
                    │ (1)
                    │
                    ↓
               peminjaman (N) ───→ (1) buku
                    ↓
                    │ (1)
                    │
                    ↓
            riwayat_denda (N)
```

## 📖 Usage Examples

### Add a New Student
```sql
INSERT INTO siswa (nama, jk, nisn, tempat_lahir, tanggal_lahir, id_kelas, tgl_masuk) 
VALUES ('Ahmad Fauzi', 'Laki-laki', '0051234567', 'Surabaya', '2010-05-15', 1, '2024-07-15');
```

### Student Borrows a Book
```sql
INSERT INTO peminjaman (nama_user, no_telp, alamat, jenis_kelamin, id_siswa, id_buku, tanggal_pinjam, batas_pengembalian) 
VALUES ('Ahmad Fauzi', '081234567890', 'Jl. Merdeka No. 10', 'Laki-laki', 1, 25, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY));
```

### View Student Borrowing History
```sql
SELECT 
    s.nama, 
    b.judul, 
    p.tanggal_pinjam, 
    p.batas_pengembalian, 
    p.status
FROM peminjaman p
JOIN siswa s ON p.id_siswa = s.id_siswa
JOIN buku b ON p.id_buku = b.id_buku
WHERE s.id_siswa = 1;
```

## 🔐 Default Credentials

**Admin Login:**
- Username: `admin`
- Password: `admin123`

⚠️ **Important:** Change the default password in production!

## 📚 Documentation

For detailed information about the schema updates, please refer to:
- **SCHEMA_UPDATE.md** - Complete documentation with examples and queries

## 🛠️ Maintenance

### Backup Database
```bash
mysqldump -u root -p tbm > backup_tbm_$(date +%Y%m%d).sql
```

### Restore Database
```bash
mysql -u root -p tbm < backup_tbm_20260120.sql
```

### Check Database Size
```sql
SELECT 
    table_name AS 'Table',
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = 'tbm'
ORDER BY (data_length + index_length) DESC;
```

## 📞 Support

For questions or issues, please contact the development team.

---

**Last Updated:** 2026-01-20  
**Database Version:** 2.0  
**Created by:** Antigravity AI Assistant
