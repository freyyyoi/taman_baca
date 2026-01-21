-- ============================================================
-- MIGRATION SCRIPT: Add Kelas and Siswa Tables
-- Database: tbm (Taman Baca)
-- Date: 2026-01-20
-- Description: Adds student and class management functionality
-- ============================================================

-- Step 1: Create kelas table
CREATE TABLE IF NOT EXISTS `kelas` (
  `id_kelas` int NOT NULL AUTO_INCREMENT,
  `nama_kelas` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Step 2: Create siswa table
CREATE TABLE IF NOT EXISTS `siswa` (
  `id_siswa` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `nipd` varchar(50) DEFAULT NULL,
  `jk` enum('Laki-laki','Perempuan') NOT NULL,
  `nisn` varchar(20) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `alamat` text,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `tingkatan` varchar(20) DEFAULT NULL,
  `id_kelas` int DEFAULT NULL,
  `tgl_masuk` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_siswa`),
  UNIQUE KEY `nisn` (`nisn`),
  UNIQUE KEY `nik` (`nik`),
  KEY `fk_siswa_kelas` (`id_kelas`),
  CONSTRAINT `fk_siswa_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Step 3: Add id_siswa column to peminjaman table
ALTER TABLE `peminjaman` 
ADD COLUMN `id_siswa` int DEFAULT NULL COMMENT 'ID siswa jika peminjam adalah siswa' AFTER `jenis_kelamin`;

-- Step 4: Add index for id_siswa in peminjaman
ALTER TABLE `peminjaman` 
ADD KEY `fk_peminjaman_siswa` (`id_siswa`);

-- Step 5: Add foreign key constraint
ALTER TABLE `peminjaman` 
ADD CONSTRAINT `fk_peminjaman_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE SET NULL ON UPDATE CASCADE;

-- ============================================================
-- SAMPLE DATA (Optional - Remove if not needed)
-- ============================================================

-- Insert sample kelas data
INSERT INTO `kelas` (`nama_kelas`) VALUES
('1A'),
('1B'),
('2A'),
('2B'),
('3A'),
('3B');

-- Insert sample siswa data
INSERT INTO `siswa` (`nama`, `nipd`, `jk`, `nisn`, `tempat_lahir`, `tanggal_lahir`, `nik`, `agama`, `alamat`, `rt`, `rw`, `tingkatan`, `id_kelas`, `tgl_masuk`) VALUES
('Ahmad Fauzi', '2024001', 'Laki-laki', '0051234567', 'Surabaya', '2010-05-15', '3578051505100001', 'Islam', 'Jl. Merdeka No. 10', '02', '05', 'SD', 1, '2024-07-15'),
('Siti Nurhaliza', '2024002', 'Perempuan', '0051234568', 'Sidoarjo', '2010-08-20', '3578082008100002', 'Islam', 'Jl. Pahlawan No. 25', '03', '02', 'SD', 1, '2024-07-15'),
('Budi Santoso', '2024003', 'Laki-laki', '0051234569', 'Surabaya', '2011-03-10', '3578031003110001', 'Islam', 'Jl. Diponegoro No. 5', '01', '03', 'SD', 2, '2024-07-15'),
('Dewi Lestari', '2024004', 'Perempuan', '0051234570', 'Gresik', '2011-11-25', '3578112511110001', 'Islam', 'Jl. Gatot Subroto No. 15', '04', '01', 'SD', 2, '2024-07-15');

-- ============================================================
-- VERIFICATION QUERIES
-- ============================================================

-- Check if tables were created successfully
SELECT 'kelas table' AS table_name, COUNT(*) AS record_count FROM kelas
UNION ALL
SELECT 'siswa table', COUNT(*) FROM siswa;

-- Check if peminjaman table was modified
SHOW COLUMNS FROM peminjaman LIKE 'id_siswa';

-- ============================================================
-- ROLLBACK SCRIPT (Use only if you need to undo changes)
-- ============================================================

/*
-- Remove foreign key constraint
ALTER TABLE `peminjaman` DROP FOREIGN KEY `fk_peminjaman_siswa`;

-- Remove index
ALTER TABLE `peminjaman` DROP KEY `fk_peminjaman_siswa`;

-- Remove column
ALTER TABLE `peminjaman` DROP COLUMN `id_siswa`;

-- Drop siswa table
DROP TABLE IF EXISTS `siswa`;

-- Drop kelas table
DROP TABLE IF EXISTS `kelas`;
*/

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================
