-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 20, 2026 at 03:09 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tbm`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int NOT NULL,
  `cover` varchar(255) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `resume` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `jumlah_halaman` int DEFAULT NULL,
  `penulis` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `isbn` varchar(50) DEFAULT NULL,
  `tahun_terbit` year DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `stok` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `cover`, `judul`, `resume`, `jumlah_halaman`, `penulis`, `isbn`, `tahun_terbit`, `penerbit`, `id_kategori`, `stok`, `created_at`) VALUES
(25, '1767580013_WhatsApp Image 2026-01-05 at 09.09.39.jpeg', 'Mitos-mitos dan Fakta-fakta seputar ASI', 'Pernahkah Anda mendengar pernyataan-pernyataan seperti: menyusui menyebabkan payudara kendur; payudara yang berukuran kecil; tidak dapat menghasilkan banyak susu; ASI pertama tidak baik bagi bayi; kolostrum ASI pertama adalah susu basi; atau jika ibu sakit, bayi akan tertular melalui ASI?\r\n\r\nTahukah Anda bahwa semua itu hanya mitos? Faktanya, ada banyak penjelasan medis yang membantah semua mitos tersebut. Semuanya akan Anda temukan dalam buku ini.\r\n\r\nDengan penjelasan yang detail, buku ini akan membeberkan kesalahan-kesalahan dari mitos tersebut. Tidak hanya itu, buku ini juga menyajikan berbagai tips agar Anda dapat menyusui bayi Anda dengan tenang sekaligus sehat.\r\n\r\nUntuk itu, segera baca buku ini! Dan, lepaskan diri Anda dari rasa takut akan mitos-mitos tersebut.', 166, 'Rianti, A.Md.Keb', '9786022554578', '2014', 'FalshBooks', 2, 1, '2026-01-05 02:26:53'),
(26, '1767582302_WhatsApp Image 2026-01-05 at 09.12.19.jpeg', 'Dahysatnya pengaruh berpikir positif bagi Ibu hamil dan Janin untuk tumbuh kembang optimal', 'Stres berat atau bahkan stres ringan selalu mengiringi jalannya kehamilan, terlebih pada kehamilan anak pertama. biasanya seorang ibu mudah terpengaruh oleh hal-hal lain yang berefek terhadap kondisi mentalnya. tidak jarang pula yang secara tiba-tiba berpikir negatif terkait dengan kondisi kandungannya. \r\npikiran-pikiran negatif semacam itu justru akan membuat ibu semakin tidak tenang. Ketika ibu sudah tidak dan tidak nyaman, si janin juga merasakan hal yang demikian. Sebab, naluri seorang janin adalah sama dengan naluri yang dirasakan oleh seorang ibu. Bagi anda yang sedang hamil, jangan sampai Anda berpikir negatif agar janin yang ada dalam kandungan Anda bisa tumbuh sempurna.', 208, 'Heryuanti Anugrah', '978-602-300-118-7', '2015', 'Widya Medika', 2, 1, '2026-01-05 03:05:02'),
(27, '1767582525_1000185142.jpg', 'Menjawab Pertanyaan Anak Anda Tentang Seks', 'Buku berjudul Menjawab Pertanyaan-Pertanyaan Anak Anda tentang Seks karya Sri Esti Wuryani Djiwandono ini merupakan panduan bagi orang tua atau pendidik dalam memberikan edukasi seks yang tepat kepada anak-anak. Buku ini membahas berbagai pertanyaan umum yang mungkin diajukan anak-anak seputar seksualitas dan memberikan saran praktis mengenai cara menjawabnya dengan bahasa yang sederhana dan sesuai usia. Tujuannya adalah untuk membantu orang tua membuka komunikasi yang sehat dan jujur dengan anak-anak mereka mengenai topik ini, sehingga anak-anak mendapatkan informasi yang akurat dari sumber tepercaya. Materi dalam buku ini kemungkinan mencakup aspek biologis, emosional, dan sosial dari seksualitas, dirancang untuk mendukung perkembangan anak yang sehat dan aman. \r\nDisclaimer: Informasi ini adalah deskripsi umum berdasarkan judul dan konteks buku, dan tidak boleh dianggap sebagai nasihat medis atau panduan pendidikan seks profesional.', 102, 'Sri Esti Wuryani Djiwadono', '-', '2001', 'Jakarta : GRASINDO', 2, 0, '2026-01-05 03:08:45'),
(28, '1767582930_WhatsApp Image 2026-01-05 at 09.20.25.jpeg', '3 Tabungan Cerdas Anak', 'Buku ini merupakan konsep sederhana tentang perencanaan keuangan yang dapat dipraktikkan oleh anak. Beberapa pembahasan yang ditamplikan, di antaranya adalah sebagai berikut.\r\n\r\nUang itu untuk apa, sih?\r\nTernyata menabung itu asik, lho.\r\nBelajar menghitung uang sambil belanja.\r\nPilih mana, menabung di BANK atau di RUMAH?\r\nWow, ternyata anak juga bisa berinversati, lho.', 102, 'Nuning Widowati, CFP', '978-602-1036-25-9', '2015', 'Trans Media Pustaka', 2, 1, '2026-01-05 03:15:30'),
(29, '1767583079_1000185121.jpg', 'Apa yang Ingin anda Ketahui Tentang Kehamilan', 'Buku berjudul Apa yang Ingin Anda Ketahui Tentang Kehamilan ini membahas berbagai pertanyaan umum seputar kehamilan. Ditulis oleh dr Mary Rauff, dr Kenneth Lyen, dr Van Weng Koon, dan Louisa Zhang, buku ini mencakup topik-topik penting seperti cara mengetahui kehamilan, keamanan berhubungan intim selama masa kehamilan, risiko penggunaan antibiotik saat hamil, konsumsi jamu, bahaya hepatitis B bagi bayi, dan tanda-tanda mendekati kelahiran. Buku ini berfungsi sebagai panduan komprehensif untuk menjawab kekhawatiran dan pertanyaan ibu hamil.', 129, 'Dr. Mary Rauff', '979-22-0182-3', '2003', 'Pt. Gramedia Pustaka', 2, 1, '2026-01-05 03:17:59'),
(30, '1767583258_WhatsApp Image 2026-01-05 at 09.33.35.jpeg', 'Sarapan sehat untuk anak balita', 'Makan pagi atau sarapan sangat bermanfaat bagi setiap orang. Buat orang dewasa, makan pagi dapat memelihara ketahanan fisik, mempertahankan daya tahan saat bekerja dan meningkatkan produktivitas kerja. Bagi anak usia sekolah, sarapan dapat memudahkan konsetrasi belajar, menyerap pelajaran, sehingga prestasi belajar pun menjadi lebik baik. Demikian juga untuk anak balita, makan pagi merupakan salah satu cara terbaik untuk membentuk pola makan yang baik bagi anak, sehingga akan menjadi kebiasaan di kelak kemudian hari.\r\n\r\nKebiasaan makan pagi juga membantu seseorang anak balita untuk memenuhi kecukupan gizinya sehari-hari. Jenis hidangan untuk makan pagi dapat dipilih dan disusun sesuai dengan kondisi, dan akan lebih baik bila terdiri dari makanan sumber zat tenaga, zat pembangun, dan zat pengatur.\r\n\r\nResep-resep hidangan di buku ini disusun berdasarkan kecukupan gizi anak balita pada saat makan pagi atau sarapan yang diharapkan dapat memenuhi 1/3 kebutuhan nutrisi dalam satu hari.', 40, 'Hindah Muaris', '9792219218', '2006', 'PT Gramedia Pustaka Utama', 2, 1, '2026-01-05 03:20:58'),
(31, '1767583514_1000185146.jpg', 'Not a little monster! : Memahami mengasuh dan mendidik anak hiperaktif', 'Buku berjudul \"Not a Little Monster! Memahami, Mengasuh, dan Mendidik Anak Hiperaktif\" karya Andri Priyatna. Buku ini merupakan panduan komprehensif yang dirancang untuk membantu orang tua dan pendidik dalam memahami kondisi anak hiperaktif. Konten buku ini berfokus pada cara-cara efektif untuk mengasuh dan mendidik anak-anak dengan kondisi hiperaktif, memberikan wawasan dan strategi praktis untuk mendukung perkembangan mereka secara positif.', 162, 'Andri Priyatna', '978-979-27-7241-8', '2010', 'Jakarta : Elex Media KOmputindo', 2, 1, '2026-01-05 03:25:14'),
(32, '1767583527_WhatsApp Image 2026-01-05 at 09.35.23.jpeg', 'Membantu Anak Menghadapi Perceraian, Kematian, Sakit, Putus Asa, Kesedihan, dan Kehilangan', 'Menjadi orangtua adalah sebuah anugerah sekaligus tantangan. Mungkin salah satu tantangan terbesar dalam kehidupan orangtua adalah membimbing anak melalui berbagai peristiwa dalam kehidupan yang belum tentu semuanya berarti bahagia.', 326, 'Barbara Coloroso', '978-602-95173-9-2', '2010', 'Jakarta Buah Hati 2010', 2, 1, '2026-01-05 03:25:27'),
(34, '1767584114_1000185147.jpg', 'Anak Alami', 'Buku ini mendorong pendekatan yang alami dan penuh kasih dalam membesarkan dan mendidik anak, menghargai proses belajar mereka yang spontan dari kehidupan sehari-hari.', 28, 'Ibu Robin Lim', '-', '2009', 'Yayasan Bumi Sehat', 2, 1, '2026-01-05 03:35:14'),
(35, '1767584245_WhatsApp Image 2026-01-05 at 09.31.56.jpeg', 'Ibu Alami', 'Buku panduan untuk kehamilan kelahiran setelah melahirkan dan menyusui', 95, 'Robin Sim', '-', '2012', 'Sokasi Banten', 2, 1, '2026-01-05 03:37:25'),
(36, '1767585211_WhatsApp Image 2026-01-05 at 10.40.03.jpeg', 'Parent Power How to Help Your Child Succeed at Primary School', 'Who is your child\'s best teacher? Who is best able to help your child succeed at school?\r\n\r\nYour Child\'s education is far too important to leave to chance or to school. As a parent, you have the power to be your child\'s most important educator. But how can you use that power?\r\n\r\nParent Power, which has been written specifically for Australian parents, will give you the knowladge and confidence to take control of your child\'s education during those vital primary school years.', 156, 'Leona Murphy, Dr Eamon Murphy', '0-7316-2464-5', '1988', 'Leaf Press', 2, 1, '2026-01-05 03:53:31'),
(37, '1767585659_1000185156.jpg', 'Gentle birth balance : persalinan holistik mind, body, and soul', 'Buku berjudul \"Gentle Birth Balance\" karya Yesie Aprillia, S.Si.T., M.Kes., membahas persalinan holistik yang mencakup aspek pikiran, tubuh, dan jiwa. Buku ini berfungsi sebagai panduan lengkap bagi semua orang untuk meningkatkan kualitas proses melahirkan dan janin yang dilahirkan, sekaligus meluruskan salah kaprah seputar gentle birth.\r\nMateri yang dibahas di dalamnya meliputi Aksi Gentle Birth Balance, alat untuk penyembuhan trauma seperti hipnobirthing dan meditasi, kehamilan yang sehat dan sadar, serta panduan yoga kehamilan. Dilengkapi pula dengan fitur tambahan seperti diari kehamilan, birth plan (labor vision), kalender program, dan panduan posisi nyaman.', 296, 'Yesie Aprilia', '978-602-1637-40-1', '2014', 'Bandung : Qanita', 2, 1, '2026-01-05 04:00:59'),
(38, '1767585701_WhatsApp Image 2026-01-05 at 10.45.43.jpeg', 'Buku Panduan Praktis Pelayanan Kesehatan Maternal dan Neonatal', 'Salah satu sasaran yang ditetapkan tahun 2010 adalah menurunkan angka kematian maternal menjadi 125 per 100.000 kelahiran hidup dan angka kematian neonatal menjadi 16 per 1000 kelahiran hidup. Untuk mencapai sasaran tersebut ditetapkan 4 strategi utama dan azas-azas pedoman operasionalisasi strategi antara lain bahwa MPS memusatkan perhatiannya pada pelayanan kesehatan maternal dan neonatal yang baku, cost effective, dan berdasarkan bukti (eviden based), pada semua tingkat pelayanan dan rujukan kesehatan, baik di sector pemerintah maupun swasta. Upaya menuju tersedianya standar pelayanan medic dalam bidang kesehatan maternal dan neonatal telah dilaksanakan memlalui berbagai kegiatan strategik dalam tahun-tahun terakhir.', 346, 'Prof. Dr. Abdul Bari Saifuddin, SpOG, MPH', '979-8150-13-9', '2014', 'PT Bina Pustaka Sarwono Prawirohardjo', 2, 1, '2026-01-05 04:01:41'),
(39, '1767586357_WhatsApp Image 2026-01-05 at 10.41.26.jpeg', 'Pelatihan Konseling Menyusui', '-', 296, 'WHO & Unicef', '-', '2011', 'AIMI Jatim', 2, 1, '2026-01-05 04:12:37'),
(40, '1767586404_1000185158.jpg', 'Gentle Birth - Melahirkan Nyaman Tanpa Rasa Sakit', 'Buku dengan judul \"Gentle Birth: Melahirkan Nyaman Tanpa Rasa Sakit\" yang ditulis oleh Yesie Aprilia S.Si.T, M.Kes dan Brenda Lynn Ritchmond, SST, membahas mengenai cara-cara dan pendekatan untuk menjalani proses persalinan yang nyaman dan minim rasa sakit.\r\nDisclaimer: Informasi dalam buku ini berkaitan dengan topik medis dan kesehatan. Selalu konsultasikan dengan profesional kesehatan atau dokter terkait kondisi medis spesifik sebelum mengambil keputusan atau tindakan berdasarkan informasi tersebut.', 288, 'Yesie Aprilia S.Si.T, M.Kes', '9789790816411', '2011', 'Grasindo', 2, 2, '2026-01-05 04:13:24'),
(41, '1767587685_WhatsApp Image 2026-01-05 at 11.19.04.jpeg', 'Macromedia Dreamweaver 4', 'Desain web adalah suatu ketrampilan yang memerlukan seni dan dukungan software yang sesuai. Macromedia Dreamweaver merupakan software yang telah memiliki banyak pengguna, baik hobiis maupun profesional. Dreamweaver dapat memudahkan kita membuat suatu situs web dari awal sampai akhir karena fasilitas layoutnya yang sangat baik serta kemampuan manajemen situs webnya yang dapat diandalkan.', 226, 'Isak Rickyanto', '797-20-2658-4', '2001', 'PT Elex Media Komputindo', 2, 1, '2026-01-05 04:34:45'),
(42, '1767588028_WhatsApp Image 2026-01-05 at 11.25.20.jpeg', 'Berkarier di bidang Broad Casting', 'Buku ini disusun selain sebagai bahan bacaan untuk mengetahui seluk beluk jenjang karier di dunia broadcasting juga buku ini dapat menjadi bahan rujukan dan atau panduan bagi siapa saja yang akan memasuki dunia kerja di bidang broadcasting', 144, 'Drs. Tommy Suprapto, Ms', '979-222-154-9', '2006', 'Media Pressindo', 2, 1, '2026-01-05 04:40:28'),
(43, '1767588185_1000185172.jpg', 'Macromedia Flash 5.0', 'Perkembangan web yang sedemikian cepat memunculkan banyak teknologi-teknologi baru. Macromedia Flash merupakan salah satu teknologi web yang memungkinkan anda untuk membuat animasi, khususnya animasi dengan flash, secara cepat dan muda.', 151, 'Sampurna', '979-20-2562-6', '2001', 'PT Elex Media Komputindo', 2, 1, '2026-01-05 04:43:05'),
(44, '1767588449_WhatsApp Image 2026-01-05 at 11.23.48.jpeg', 'Teknik Jurnalistik Tuntunan praktis untuk menjadi wartawan', 'kuasai teknik dasar (5W+1H, wawancara, penulisan lugas), patuhi Kode Etik Jurnalistik (independen, berimbang, tak bohong, lindungi narasumber), bangun portofolio kuat, dan asah soft skills (analisis, komunikasi, digital) melalui pengalaman praktis, seperti di media kampus, sambil terus mengasah wawasan dan integritas untuk menghasilkan berita relevan dan terpercaya.', 141, 'Patmono Sk', '979-415-958-1', '2006', 'PT BPK Gunung Mulia', 2, 1, '2026-01-05 04:47:29'),
(45, '1767588564_1000185177.jpg', 'Creator.Inc', 'Creator.Inc\r\n\r\nStok Barang Habis\r\nProduct image\r\nArif Rahman\r\nCreator.Inc\r\nRp64.000\r\nFavourite switch\r\n\r\nfree shipping logo\r\nBebas Ongkir, Rp0.\r\nPilih toko terdekat dan opsi pengiriman “Ambil di Toko” saat checkout.\r\n\r\nVoucher\r\nLihat Semua\r\nvoucher line illustration\r\ncoin illustration\r\nTambahan 5% Promo HUT 41 Elex Media\r\nDiskon 5%\r\nDiskon Belanja\r\nBerlaku s/d 15 Januari 2026\r\nMin. Belanja Rp150.000\r\nInfo\r\nKode:\r\nHUT41ELEX\r\nvoucher line illustration\r\ncoin illustration\r\nPotongan Ongkir 10K HUT 41 Elex\r\nDiskon Rp10.000\r\nDiskon Ongkir\r\nBerlaku s/d 15 Januari 2026\r\nMin. Belanja Rp150.000\r\nInfo\r\nKode:\r\nONGKIRHUT41\r\nvoucher line illustration\r\ncoin illustration\r\nVoucher Tambahan 5%\r\nDiskon 5%\r\nDiskon Belanja\r\nBerlaku s/d 31 Januari 2026\r\nMin. Belanja Rp150.000\r\nInfo\r\nKode:\r\nBUKUSERU5\r\nDeskripsi\r\nPernahkah Anda merasa sangat percaya diri ketika membuka bisnis dan merilisnya? Yakin bahwa bisnis ini akan berhasil karena sudah memiliki skill yang diakui dan modal yang tak sedikit? Akan tetapi kemudian, dalam hitungan bulan Anda tak memiliki banyak pelanggan. Bahkan, modal yang digelontorkan hampir habis untuk keperluan promosi. Lalu, Anda bertanya-tanya, letak kesalahannya?\r\n\r\nDunia bisnis berubah dengan sangat cepat. Model bisnis yang Anda pelajari beberapa tahun lalu bisa jadi sudah berubah saat ini. Dirangkum berdasarkan riset selama enam tahun dan wawancara kepada puluhan narasumber, buku ini akan menyajikan rumus pasti yang wajib dimiliki oleh seorang kreator ketika memutuskan untuk berbisnis, seperti:\r\n- Mengenali jenis-jenis profesi baru yang muncul selama 10 tahun terakhir\r\n- Menemukan model bisnis yang tepat\r\n- Menyeimbangkan keterampilan teknis dengan keterampilan bisnis\r\n- Strategi uji coba yang tepat sasaran\r\n- Menemukan mitra usaha yang kompeten\r\n- Cara baru promosi via sosial media\r\n\r\n“Buku ini memuat entrepreneurs skills yang bisa diaplikasikan dalam membangun karier sebagai kreator.” — Merry Riana, motivator wanita no.1 di Indonesia & Asia\r\n\r\nInformasi Buku\r\nJudul Buku : Creator.Inc\r\nPenerbit : Bentang Pustaka\r\nPenulis : Arif Rahman\r\nTanggal Terbit : 9 Maret 2017\r\nJumlah Halaman : 312 halaman\r\nFormat Buku : Soft Cover\r\nBerat Buku : 300 gram\r\nDimensi : 13 x 25 cm\r\nTeks Bahasa : Bahasa Indonesia\r\nISBN : 9786022912996\r\nSKU : 207864092\r\nHarga : Rp64.000\r\nBaca Selengkapnya\r\nDetail Buku\r\nPenerbit\r\nBentang Pustaka\r\nTanggal Terbit\r\n9 Mar 2017\r\nISBN\r\n9786022912996\r\nHalaman\r\n312\r\nBahasa\r\nIndonesia\r\nPanjang\r\n25.0 cm\r\nLebar\r\n13.0 cm\r\nBerat\r\n0.50 kg\r\nUlasan Produk\r\n404\r\nBelum ada ulasan untuk produk ini\r\nJadilah yang pertama dalam memberikan ulasan!\r\n\r\nTulis Ulasan\r\n\r\nContact CS\r\nHubungi CS\r\n\r\nWishlist\r\n\r\nDeskripsi\r\nPernahkah Anda merasa sangat percaya diri ketika membuka bisnis dan merilisnya? Yakin bahwa bisnis ini akan berhasil karena sudah memiliki skill yang diakui dan modal yang tak sedikit? Akan tetapi kemudian, dalam hitungan bulan Anda tak memiliki banyak pelanggan. Bahkan, modal yang digelontorkan hampir habis untuk keperluan promosi. Lalu, Anda bertanya-tanya, letak kesalahannya?\r\n\r\nDunia bisnis berubah dengan sangat cepat. Model bisnis yang Anda pelajari beberapa tahun lalu bisa jadi sudah berubah saat ini. Dirangkum berdasarkan riset selama enam tahun dan wawancara kepada puluhan narasumber, buku ini akan menyajikan rumus pasti yang wajib dimiliki oleh seorang kreator ketika memutuskan untuk berbisnis, seperti:\r\n- Mengenali jenis-jenis profesi baru yang muncul selama 10 tahun terakhir\r\n- Menemukan model bisnis yang tepat\r\n- Menyeimbangkan keterampilan teknis dengan keterampilan bisnis\r\n- Strategi uji coba yang tepat sasaran\r\n- Menemukan mitra usaha yang kompeten\r\n- Cara baru promosi via sosial media\r\n\r\n“Buku ini memuat entrepreneurs skills yang bisa diaplikasikan dalam membangun karier sebagai kreator.” — Merry Riana, motivator wanita no.1 di Indonesia & Asia', 312, 'Arif Rahman', '9786022912996', '2017', 'Bentang Pustaka', 2, 1, '2026-01-05 04:49:24'),
(46, '1767588845_WhatsApp Image 2026-01-05 at 11.20.15.jpeg', 'Jurnalistik Televisi menjadi reporter profesional', 'TV, siapapun anda pasti sudah sangat mengenal ‘kotak ajaib’ ini. Bahkan anda mungkin punya acara favorit yang tidak ingin dilewatkan. Di Indonesia, TVRI merupakan generasi perintis. Setelah sekian lama berselang bermunculanlah tv-tv swasta termasuk di dalamnya tv-tv komunitas, yang jumlahnya kian bertambah. Dari sudut teknologi, kehadiran tv boleh diacungi jempol. Lewat layar tv lah penduduk desa terpencil di Indonesia bisa menyaksikan telinga Holified sobek digigit Tyson persis pada saat pertarungan itu terjadi. Hal yang sama ketika seluruh penduduk dunia menyaksikan dahsyatnya gempuran senjata AS, juga saat peluru-peluru kendali itu menghujam bumi Irak. Jadi untuk menyaksikan suatu pristiwa, tidak mesti berada di loksi kejadian. Tapi dalam hal materi (content), banyak orang sering berbeda dalam menilai sebuah tayangan. Sebab segala aspek yang terkandung dalam tayangan itu akan bersentuhan dengan nilai-nilai moral yang hidup dalam masyarakat. Kadang aspek-aspek nilai itu tidak selalu sejalan.', 235, 'Deddy Iskandar Muda', '979-692-239-8', '2003', 'PT Remaja Rosdakarya', 2, 1, '2026-01-05 04:54:05'),
(47, '1767588910_1000185178.jpg', 'Menggambar 3D dengan Autocad 2000', 'Dapat menguasai penggambaran 3D dalam AutoCAD merupakan dambaan setiap drafter AutoCAD, namun untuk dapat menguasainya memerlukan sarana dan prasarana yang memadai. Minimnya buku-buku yang khusus membahas teknik penggambaran 3D dalam AutoCAD merupakan salah satu kendala utama yang dihadapi para drafter.', 224, 'Handi Chandra', '9792013458', '2010', 'PT Elex Media Komputindo', 2, 1, '2026-01-05 04:55:10'),
(48, '1767590417_1000185182.jpg', 'Kesebelasan Gen Halilintar My Friends My Stars Uzbekistan Negara', 'Buku ini mengisahkan petualangan pasangan orang tua bersama sebelas anak mereka, yang menyebut diri mereka \"Kesebelasan Gen Halilintar\", saat menjelajahi Uzbekistan. Perjalanan ini merupakan bagian dari kebiasaan keluarga tersebut untuk berkeliling dunia ke berbagai negara di lima benua sebagai pebisnis sekaligus traveler. Uniknya, perjalanan ini dilakukan tanpa asisten atau pembantu, di mana setiap anggota keluarga memiliki peran dan tugas masing-masing, layaknya sebuah tim. Uzbekistan menjadi salah satu negara favorit keluarga ini karena kekayaan sejarah Islamnya, dengan banyaknya masjid dan musoleum tokoh-tokoh penting Islam.', 221, 'Lenggoni Faruk', '978-602-72143-1-6', '2026', 'GenH Media', 6, 1, '2026-01-05 05:20:17'),
(49, '1767591215_WhatsApp Image 2026-01-05 at 11.21.05.jpeg', 'Kesebelasan Genhalilintar My Brother My Builder', 'Gen dan Halilintar dikaruniai sebelas anak kandung melalui persalinan normal, kompak mengurus rumah seperti hotel, merintis bisnis, melanglang buana sampai ke ujung dunia \" The End of the World\". Sebelas bersaudara memiliki sebelas YouTube Channel sesuai nama masing-masing, parents couple channel \"Halilintar Lenggogeni\", dan Family Channel \"Gen Halilintar”. 13 YouTube Channel serentak telah mendapat anugerah 13 YouTube Golden Play Button & 3 Diamond Play Button. Maha Besar Tuhan!\r\nDalam kesusahan ada kemudahan. Dimana ada kesempitan di sana ada kesempatan. Ada minus ada plus. Turun naik kehidupan jadi baik dan positif asal dijalani dengan jiwa besar, dengan rasa persaudaraan yang tinggi. Obat itu pahit tapi menyehatkan. Pupuk itu busuk tapi menyuburkan. Menderita bukan karena miskin harta tapi miskin cita-cita dan miskin cinta. Ada bulan madu dan ada bulan empedu. Apa, mengapa dan bagaimana Gen Halilintar melalui miskin luar biasa? bahkan dijadikan modal untuk menjadi kaya luar biasa.', 224, 'Lenggogeni Faruk', '9786027214323', '2016', 'GENHALILINTAR MEDIA', 6, 1, '2026-01-05 05:33:35'),
(50, '1767591365_WhatsApp Image 2026-01-05 at 11.22.34.jpeg', 'Kesebelasan Genhalilintar-My Family My Team', 'Gen dan Halilintar dikaruniai sebelas anak kandung melalui persalinan normal, kompak mengurus rumah seperti hotel, merintis bisnis, melanglang buana sampai ke ujung dunia.\r\n\r\nSebelas bersaudara tersebut memiliki sebelas YouTube Channel sesuai nama masing-masing, parents couple channel \"Halilintar Lenggogeni\", dan Family Channel \"Gen Halilintar. 13 YouTube Channel serentak telah mendapat anugerah 13 YouTube Golden Play Button & 3 Diamond Play Button!\r\n\r\nDalam kesusahan ada kemudahan. Di mana ada kesempitan di sana ada kesempatan. Ada minus ada plus. Turun naik kehidupan jadi baik dan positif asal dijalani dengan jiwa besar, dengan rasa persaudaraan yang tinggi. Obat itu pahit tapi menyehatkan.', 330, 'Lenggogeni Faruk', '9786027214309', '2015', 'Sugma Corpora Indonesia', 6, 1, '2026-01-05 05:36:05'),
(51, '1767594025_1000185194.jpg', 'Analisis Teks Media : Suatu Pengantar Untuk Analisis Wacana, Analisis Semiotik dan Analisis Framing', 'Banyak pendekatan yang bisa digunakan dalam menganalisis teks media. Pendekatan tersebut masing-masing punya keterbatasan. Semiotik, misalnya, lebih berurusan dengan \'tanda\' sebagai sebuah sistem. Analisis wacana lebih berurusan dengan \'realitas penggunaan tanda\'. Sementara analisis framing lebih berurusan dengan aspek \'politik tanda\'. Buku ini memadukan ketiga pendekatan tersebut secara komprehensif. Ini merupakan sebuah buku yang penting bagi mahasiswa, pengajar, dan profesional di bidang-bidang komunikasi, media, dan bahasa dalam setiap upaya memahami sistem tanda, teks, ideologi, dan realitas sebagai sebuah kesatuan yang tidak dapat dipisahkan. Buku ini menyadarkan pembaca bahwa wacana apapun, bahkan berita, adalah suatu konstruksi yang bersifat ideologis.', 200, 'Drs. Alex Sobur, M.Si.', '9796921421', '2001', 'Remaja Rosdakarya', 2, 1, '2026-01-05 06:20:25'),
(52, '1767594208_WhatsApp Image 2026-01-05 at 13.14.04.jpeg', 'The Starbucks Experience 5 Prinsip untuk Mengubah Hal Biasa menjadi Luar Biasa', 'Bagaimana Starbucks mengubah secangkri kopi menjadi sebuah fenomena bisnis yang mendunia? Dengan akses unik untuk mendekati sumber daya dan personel Starbucks, Joseph Michelli berhasil mengumpulkan 5 prinsip kunci kepemilikan yang dapat mengubah sebuah gagasan biasa menjadi sebuah pengalaman yang luar biasa.', 233, 'Joseph A. Michelli', '0-07-147784-5', '2006', 'Erlangga Group', 2, 1, '2026-01-05 06:23:28'),
(53, '1767594452_1000185195.jpg', 'Jurnalistik televisi teknik memburu dan menulis berita', 'Buku yang berjudul Jurnalistik Televisi: Teknik Memburu dan Menulis Berita, yang ditulis oleh Drs. Arifin S. Harahap, M.Si. Buku ini membahas teori dan praktik dalam bidang jurnalistik televisi, dengan fokus pada teknik-teknik penting seperti meliput, memburu, dan menulis berita untuk media penyiaran. Sampul buku menampilkan ilustrasi seorang juru kamera yang sedang merekam, serta beberapa gambar kecil yang menunjukkan aktivitas di studio televisi dan proses produksi berita, memberikan gambaran visual tentang isi buku yang bersifat praktis dan mendidik.', 120, 'Arifin S Harapan', '9796837935', '2007', 'Indeks', 2, 1, '2026-01-05 06:27:32'),
(54, '1767595105_1000185202.jpg', 'The Power of Social & Emotional Intelligence', 'Buku social intelligence dan emotional intelligence ini memuat dan mengungkap bagaimana kecerdasan-kecerdasan membantu Anda untuk mencapai impian yang diinginkan. Kecerdasan sosial merupakan kemampuan untuk beradaptasi dan diterima oleh lingkungan sekitar, sedangkan kecerdasan emosional merupakan kemampuan seseorang dalam mengontrol diri terhadap segala hal yang negatif.\r\n\r\nSelama ini kita hanya terpaku pada kecerdasan intelektual saja, seperti angka dalam ijazah membuktikan statistik kemampuan Anda. Nah, apa artinya kecerdasan intelektual dan diimbangi oleh kemampuan beradaptasi dan kontrol diri. Sehingga tak jarang kita temui seseorang yang cerdas namun arogan.\r\n\r\nDalam buku ini juga akan dikisahkan bagaimana kedua kecerdasan ini membantu banyak tokoh-tokoh dunia dalam mencapai kejayaaannya. Seperti Jack Ma yang sabar dalam menghadapi kerasnya kehidupan namun saat ini ia berhasil sebagai pimpinan perusahaan e-commerce terbesar di tiongkok dengan kapitalisasi pasar hingga milyaran dollar, Alibaba. Hal tersebut membuktikan bahwa kecerdasan selain kecerdasan intelektual membawa manfaat bagi mereka yang memilikinya.\r\n\r\nAnda juga akan diajak berlatih serta diberikan tips dan saran bagaimana cara terbaik untuk mengasah kemampuan dua kecerdasan ini sehingga bisa diaplikasikan di kehidupan sehari-hari.', 372, 'Ridho Aldily', '9786026595393', '2017', 'Anak Hebat Indonesia', 2, 1, '2026-01-05 06:38:25'),
(55, '1767595378_WhatsApp Image 2026-01-05 at 13.30.45.jpeg', 'Cinta yang Berpikir (Edisi Revisi)', 'Modal awal untuk menjadi orangtua yang baik adalah rasa cinta mendalam kepada anak-anak. Tetapi cinta saja ternyata tidak cukup. Kita butuh a thinking love, cinta yang dilengkapi dengan pengetahuan dan perenungan.\r\n\r\nBuku ini menyajikan pokok-pokok pemikiran pendidik Inggris terkemuka Charlotte Mason tentang pendidikan menyeluruh berbasis karakter yang tak lekang dimakan zaman, baik yang filosofis maupun praktis.', 263, 'Ellen Kristi', '978-979-8816-36-9', '2016', 'Ein Institute', 2, 1, '2026-01-05 06:42:58'),
(56, '1767595724_WhatsApp Image 2026-01-05 at 13.31.36.jpeg', 'Speak To Change', 'Jangan sepelekan sambutan, pidato, dan presentasi. Sejarah mencatat bagaimana kekuatan kata mampu membawa banyak perubahan besar dalam peradaban umat manusia dari masa ke masa.\r\n\r\nSaat diberi kesempatan untuk berpidato, berikan pidato sebaik mungkin. Karena bisa jadi apa yang Anda sampaikan akan dapat mengubah dunia atau setidaknya mengubah hidup seseorang.\r\n\r\nPastikan kata-kata yang Anda ucapkan positif dan bermakna, sehingga dunia di sekitar Anda menjadi bersahabat. Ubahlah kata-kata yang sering kita ucapkan, maka dunia akan berubah seperti yang sering kita ucapkan.\r\n\r\nPidato, sambutan, dan presentasi bukanlah momen formalitas. Jadikan itu kesempatan untuk menggerakkan orang lain dan bahkan meningkatkan kinerja tim.\r\n\r\nOrang biasa hanya berbagi informasi, sedangkan orang di atas rata-rata berbagi gagasan yang menggerakkan.\r\n\r\nBuku Speak to Change saya tulis untuk membantu Anda membuat pidato, sambutan, presentasi, dan training menjadi kekuatan yang menggerakkan.\r\n\r\nBuku ini juga berguna bagi para pemimpin di perusahaan atau organisasi Anda. Angkat derajat para pimpinan di perusahaan atau organisasi Anda dengan punya kemampuan bicara yang mengubah dunia dan lingkungan mereka.', 312, 'Jamil Azzaini', '9786020322766', '2015', 'Gramedia Pustaka Utama', 2, 2, '2026-01-05 06:48:44'),
(57, '1767596072_WhatsApp Image 2026-01-05 at 13.28.54.jpeg', 'Mahasiswa 1/2 Dewa', 'Bagaimana IPK bisa bagus jika kegiatan organisasi berjibun? Kalau mau IPK bagus, ya nggak bisa aktif di organisasi. Harus pilih salah satu. Mau IPK atau Organisasi?\r\n\r\nMenjadi mahasiswa dengan IPK bagus itu biasa. Mahasiswa dengan segudang kegiatan multi-organisasi juga biasa. Namun, menjadi mahasiswa dengan IPK bagus, aktif di multiorganisasi, dan mampu membawa manfaat bagi banyak orang, bahkan menggemparkan dunia, itu baru SETENGAH DEWA! Baca dan taklukkan setiap tantangan dalam buku ini. Bersiaplah menjadi mahasiswa setengah dewa dan gemparkan dunia!', 138, 'Martga Bella Rahimi, S. ked', '978-602-02-6757-9', '2015', 'PT Elex Media Komputindo', 2, 1, '2026-01-05 06:54:32'),
(58, '1767596151_1000185204.jpg', 'Berpikir Cara Einstein', 'Buku Berpikir Cara Einstein (judul asli: How to Think Like Einstein) karya Scott Thorpe membahas siasat dan teknik untuk memecahkan masalah-masalah yang membingungkan dengan cara yang kreatif dan tidak konvensional. Fokus utamanya adalah melanggar \"aturan-aturan\" kemapanan berpikir untuk menemukan solusi jenius tersembunyi.', 278, 'Scott Thorpe', '-', '2002', 'Interaksara', 2, 1, '2026-01-05 06:55:51'),
(59, '1767596974_1000185225.jpg', 'Living the 7 Habits. Bahasa Indonesia Menerapkan 7 kebiasaan dalam kehidupan sehari-hari', 'Buku ini berfokus pada penerapan tujuh kebiasaan utama untuk mencapai efektivitas pribadi dan profesional. Kebiasaan-kebiasaan tersebut dibagi menjadi tiga tahap: kemenangan pribadi (proaktif, mulai dengan tujuan akhir, dahulukan yang utama), kemenangan publik (berpikir menang-menang, berusaha memahami lebih dulu baru dipahami, sinergi), dan pembaharuan diri (asah gergaji). Buku ini menekankan bahwa efektivitas sejati berasal dari pergeseran paradigma internal, dari ketergantungan menuju kemandirian, dan akhirnya menuju saling ketergantungan yang efektif. Melalui berbagai cerita, buku ini menunjukkan bagaimana prinsip-prinsip tersebut membantu orang mengatasi tantangan, membangun hubungan yang lebih kuat, dan mencapai tujuan hidup mereka secara lebih bermakna.', 442, 'Stephen R.Covey', '-', '2002', 'Binarupa Aksara', 2, 0, '2026-01-05 07:09:34'),
(60, '1767684979_WhatsApp Image 2026-01-06 at 14.25.20.jpeg', 'Mengapa percaya', 'Buku ini memuat koleksi jawaban-jawaban tepat yang disertai dengan beberapa teks bukti. Masing-masing pertanyaan dijawab dalam pasal terpisah, disertai ringkasan atau inti setiap argumentasi. Buku ini sangat baik bagi mahasiswa-mahasiswa dan adalah keharusan bagi orang-orang yang ingin mendalami kebenaran kekristenan.', 160, 'Sproul, R.C.', '979-9532-54-X', '2003', 'Departemen literatur saat', 6, 1, '2026-01-06 07:36:19'),
(61, '1767685272_1000185550.jpg', 'OTODIDAK KUASAI 400 TANYA JAWAB FIQIH WANITA', 'Buku berjudul Otodidak Kuasai 400 Tanya Jawab Fiqih Wanita karya Ust. Mumtaz Zainuddin adalah sebuah panduan komprehensif yang mengupas 400 masalah fikih kontemporer khusus untuk wanita. Materi yang dibahas dalam buku ini sangat beragam, mencakup topik-topik penting seperti thaharah, haid, nifas, istihadhah, tayamum, shalat, keimanan, ziarah kubur, kurban dan akikah, zakat dan infaq, puasa, haji dan umrah, dan lain sebagainya. Buku ini dirancang untuk menjawab beragam pertanyaan fikih wanita kontemporer secara tuntas dalam satu volume.', 188, 'Mumtaz Zaenuddin', '9789-623-09-0917-7', '2024', 'PT RANAH BUKU', 6, 1, '2026-01-06 07:41:12'),
(62, '1767685287_1000988836.jpg', 'DI BALIK ARISAN', 'Kumpul bersama teman arisan memang bisa bikin lupa waktu. Ada saja obrolan yang sayang bila ditinggal pulang lebih dulu. Nah.. obrolan inilah yang ingin diceritakan para ladies di Arisan Berry dalam buku terbaru mereka, Di Balik Arisan.', 249, 'KOMUNITAS ARISANBERRY', '-', '2012', 'NulisBuku', 3, 1, '2026-01-06 07:41:27'),
(63, '1767685429_WhatsApp Image 2026-01-06 at 14.32.59.jpeg', 'Jangan Grogi!', 'Dunia yang penuh dengan aktivitas dan dinamika kehidupan, khususnya bagi masyarakat ilmiah dan para intelektual seperti mahasiswa, dosen, para pakar, cendekiawan, pejabat, tokoh agama, tokoh masyarakat dan sebagainya, yang dengan senang hati dan penuh antusias mengikuti dan melakukan aktivitas pertemuanpertemuan. Buku ini akan menambah wawasan, pengetahuan dan kepiawaian tokoh-tokoh masyarakat dalam mengikuti atau memimpin kegiatan seperti diskusi, rapat, sidang, debat, dan lain sebagainya.”\r\n-- Hm. Irsyad Djuwaeli\r\nKetua majelis amanah mathla ‘ul anwar/ Tenaga ahli utama deputi kantor staf presiden\r\n\r\n‘’Memimpin sidang atau dikusi dalam skala besar yang dilihat banyak orang, terlebih lagi kegiatan tersebut disiarkan oleh media massa, bukanlah hal yang mudah. Buku ini mampu memberikan petunjuk praktis bagaimana memimpin persidangan atau diskusi dengan baik, efektif, dan profesional.’’\r\n-- Adv. Tjoetjoe Sandjaja Hernanto, SH., MH, CLA, CLI\r\nPresiden DPP Kongres Advokat Indonesia', 124, 'Wishnu Sorhardjo', '978-602-02-9550-3', '2025', 'PT Elex Media Komputindo', 2, 1, '2026-01-06 07:43:49'),
(64, '1767685701_WhatsApp Image 2026-01-06 at 14.28.33.jpeg', 'UKM Zaman Now', 'Punya bisnis sendiri—meskipun kecil-kecilan—sedang menjadi tren. Semua orang memendam cita-cita menjadi pengusaha. Semakin banyak pula kampus yang membuka jurusan maupun mata kuliah di bidang kewirausahaan. Dana Corporate Social Responsibility (CSR) dari berbagai perusahaan pun tidak sedikit yang dikucurkan kepada para pelaku UKM.\r\n\r\nHanya saja, tidak semua orang berhasil mewujudkan impiannya menjadi pengusaha sukses. Tidak sedikit usaha mikro, kecil, maupun menengah yang stagnan atau bahkan mati di tengah jalan. Modal semangat saja ternyata tidak cukup untuk mengantarkan sebuah bisnis naik ke panggung yang lebih tinggi dan meraih kesuksesan.\r\n\r\nBuku ini tidak hanya mengupas fenomena naik daunnya bisnis UKM di Indonesia. Di dalamnya, pembaca juga akan menemukan penjelasan mengenai profil serta tips untuk menjadi wirausahawan. Semuanya tentu disesuaikan dengan konteks “zaman now” yang penuh tantangan sekaligus menjanjikan berbagai peluang.', 124, 'Jacky Mussry & Ardhi Ridwansyah', '978-602-06-1184-6', '2018', 'PT Gramedia Pustaka Utama', 2, 1, '2026-01-06 07:48:21'),
(65, '1767685718_1000988866.jpg', 'PETA JALAN UKM 4.0', 'Peta Jalan UMKM 4.0 adalah strategi komprehensif untuk mendorong transformasi digital UMKM Indonesia dengan fokus pada digitalisasi menyeluruh (etalase fisik ke ekosistem digital), inovasi produk berdaya saing global, penguatan SDM, akses modal cerdas, dan ekosistem kolaboratif, sebagai upaya memanfaatkan potensi ekonomi digital besar dan mewujudkan UMKM profesional, produktif, kreatif, serta entrepreneurial agar mampu bersaing di era Industri 4.0 dan ekonomi digital global.', 95, 'Edo Rinaldo, Christian M. Marpaung, Aji Hogantara', '978-602-03-7769-8', '2017', 'PT Gramedia Pustaka Utama', 2, 1, '2026-01-06 07:48:38'),
(66, '1767685778_1000185553.jpg', 'Brand Belief : Strategi Membangun Merek Berbasis Keyakinan', 'Berbasis Keyakinan\" karya Andi M. Sadat berupaya meyakinkan para praktisi dan profesional bahwa membangun merek secara langgeng mustahil dilakukan tanpa keyakinan yang kuat. Hanya merek yang memiliki keyakinan tinggi yang mampu bertahan di tengah pasar yang terus berubah. Penjelasan dalam buku ini disampaikan secara lugas, membuatnya mudah dibaca dan dipahami.', 202, 'Andi M.Sadat', '978-979-061-034-7', '2009', 'Salemba Empat', 2, 1, '2026-01-06 07:49:38'),
(67, '1767685953_WhatsApp Image 2026-01-06 at 14.26.40.jpeg', 'Maaf Tuhan, Aku tidak ada Waktu', 'Bberapa bulan lalu, tepatna pada bulan Ramadhan, saya pergi ke sebuah statiun kereta api untuk menjemput sepupu yang mudik dari jakarta. Di stasiun, banyak orang antre berjam-jam, baik untuk mendapatkan tiket ataupun menunggu kedatangan kereta api. Bahkan, ketika terdengar suara adzan dari sebuah mushala yang tak jauh dari ststiun, merka masih stay di tempatnya. suara adzan tidak sedikit pun mengusik mereka\r\naktivitas dan kesibukan sehari-hari membuat jarak kita dengan Tuhan makin menjauh. Kita lebih sering mengutamakan urusan dunia daripada bergegas untuk menemabh dan menghamba kepada sang khaliq. berulang kali kita menjadi sok sibuk untuk memenuhi kebahagian dunia hingga lupa banyak aktivitas yang kita lakukan itu menjauhkan diri kepada Tuhan.', 128, 'Ahmad Syauqi', '978-623-09-0463-9', '2025', 'Ramah buku', 3, 1, '2026-01-06 07:52:33'),
(68, '1767686096_1000988823.jpg', 'SEMUA ADA PROSESNYA', 'Apakah Anda pernah merasa tak sebaik orang lain? Terjebak dalam lingkaran perbandingan tak berujung yang menggerogoti kepercayaan diri Anda?\r\n\r\n\r\nBuku \"Semua Ada Prosesnya\" karya Rendy Ariyanto mengungkap kebenaran di balik perbandingan sosial yang kerap kita lakukan. Tidak jarang, kita terjebak dalam bayang-bayang kesuksesan orang lain, lalu merasa tak berharga.', 110, 'RENDY ARIYANTO', '978-623-09-0462-2', '2022', 'Ranah Buku', 2, 1, '2026-01-06 07:54:56'),
(69, '1767686218_1000185554.jpg', 'CHECK UP KEPRIBADIANMU', 'Check Up Kepribadianmu merupakan sebuah buku yang memberikan soal-soal untuk menguji bagaimana kepribadian dirimu. Dalam buku ini terdapat berbagai macam pertanyaan mulai dari tes kepribadian dari bahasa tubuh, otak kanan atau otak kiri, mengetahui tipe belajar anda, menguji pemikiran berpikir yang cenderung feminim atau maskulin hingga mengetes kepribadian apakah anda jatuh cinta. Selama membaca buku ini kamu akan menemukan jawaban dari pertanyaan\r\nBagaimana Mengetahui Tipe Belajar Anda?, Apakah Cara Berpikir Cenderung Feminin Atau Maskulin?, Apakah Anda Tipe Orang Yang Drama Queen(King)?, Apakah Kamu Seorang Yang Easy Going Atau Sensitif?, Apakah Kamu Tipe Orang Kreatif?, Apakah Kamu Seorang Yang Romantiskah? atau Apakah kamu Posesif? secara detail dan komplit.\r\nBuku ini bercerita tentang bagaimana cara untuk melihat kepribadian seseorang, apakah itu kepribadian diri anda sendiri, pacar, kekasih, keluarga, teman atau yang lainnya. Dalam buku ini akan dikupas tentang segala kepribadian seseorang.\r\nBuku ini ditulis dengan gaya bahasa yang menarik, serta mudah dipahami oleh pembaca secara umum. Secara fisik, buku ini dikatakan menarik, dengan desain cover juga sesuai tema, sehingga menambah daya tarik terhadap buku tersebut.', 268, 'Psikologi Corner', '9786026673084', '2017', 'Jasmine Asyahida', 2, 1, '2026-01-06 07:56:58'),
(70, '1767687582_1000185560.jpg', 'Rahasia sukses membangun kecerdasan emosi dan spiritual : ESQ emotional spiritual question the ESQ way 165', '\"Ary Ginanjar membawa kekuatan besar ESQ menuju wajah Islam yang simpatik. Ari membawa suara kebijaksanaan, dan kata-katanya membuka hati saya untuk melihat keindahan agama yang sebelumnya tidak bisa saya pahami. Buku ini menyejukkan hubungan antara Muslim dan non-Muslim, dan memperkaya kehidupan spiritual kita.\"Penulis buku, \"SQ: Spiritual Itelligence\" dan \"Spiritual Capital\"Buku ini sangat bermanfaat bagi mereka yang menginginkan pencerahan kecerdasan emosi dan spiritual.\"TAN SRI DATO (Dr) AHMAD SARJI BIN ABDUL HAMID,Chairman of Institute of Islamic Understanding, Malaysia \"Konsep yang tertuang dalam buku dan training ESQ selain memberikan wacana baru dalam dunia akademis, juga memberikan metoda yang berbeda dalam pembentukan sumber daya manusia unggul yang siap dengan tantangan jaman tanpa kehilangan jati diri.\"Prof Dr der Soz Drs GUMILAR RUSLIWA SOMANTRI,Rektor Universitas Indonesi\"Buku dan Training ESQ menuntun sinergi intelektual-emosional-spiritual; meneguhkan kesadaran hubungan Tuhan-Manusia-Kehidupan, yang dengan mudah dapat dipahami secara akademis, bisnis, dan pemerintahan. The ESQ Way 165 menjadi salah satu instrumen penjaga keutuhan NKRI yang berdasar Pancasila dan UUD 1945 menuju Indonesia Emas 2020.\"\"Buku ESQ memberikan pencerahan dan mudah dicerna dalam melakukan transformasi ke-Islaman dari tekstual ke kontekstual, dan dari sebuah ide (gagasan) menuju operasional. Ary telah menempatkan Islam secara adil dan proporsional dan menegakkan kembali Islam sebagai agama yang Rahmatan lil Alamin.\"\"Generasi sekarang sedang menghadapi permasalahan kronis, yaitu tidak terintegrasinya antara otak dan hati. Buku ini adalah langkah signifikan yang mengintegrasikan akal dan emosi dalam praktik kehidupan, bahkan menyertakan pula unsur spiritual sehingga terjadi integrasi IQ, EQ, dan SQ. Saya berharap akan terjadi suatu perubahan revolusioner, khususnya dalam kurikulum pendidikan di Indonesia. Buku ini tentu adalah sebuah karya dan kajian yang ditulis melalui perpaduan akal yang jernih dan kemurnian hati.\"Prof Dr H.A. SYAFI\'I MAARIF,Tokoh Muhammadiyah\"Ada tiga syarat utama menjadi seorang eksekutif atau entrepreneur yang berhasil, yaitu: Knowledge, Skill dan Attitude. Bagian tersulit dari ketiganya adalah Attitude, dan ESQ telah berhasil \'menaklukannya\'. Dalam waktu yang singkat, dengan hasil yang luar biasa.', 410, 'Ary Ginanjar Agustian', '978-979-13286-3-0', '2011', 'Arga Tilanta', 2, 0, '2026-01-06 08:19:42'),
(71, '1767688376_1000185561.jpg', 'SWOT Balanced Scorecard : Teknik Menyususn Strategi Korporat yang Efektif plus Cara Mengelola Kinerja dan Risiko', 'Search books ...\r\nsearch icon\r\n\r\nShare\r\nfb\r\ntwitter\r\nlinked in\r\nwhatsapp\r\nemail\r\nHome\r\nCategories\r\nDetail\r\nSWOT Balance Scorecard\r\n \r\nSWOT Balance Scorecard\r\nAuthor: Freddy Rangkuti\r\nCategory: Self-Improvement\r\nSummary\r\nDetails\r\n 0\r\n\r\nAlat ukur yang paling banyak digunakan dalam dunia usaha saat ini adalah Analisis SWOT dan Balanced Scorecard. Freddy Rangkuti menggabungkan dua model populer tersebut menjadi kekuatan baru yang berdampak sangat dahsyat terhadap strategi dan kinerja perusahaan. Penggunaan kedua alat ukur ini secara sinergis akan menghasilkan kecepatan dan kemudahan dalam memantau dan mengendalikan jalannya suatu bisnis.\r\n\r\nDalam buku ini, pembaca tidak hanya sekadar mempelajari teori, tetapi juga diajak langsung mengimplementasikan SWOT Balanced Scorecard. Buku ini membumikan SWOT Balanced Scorecard dengan berbagai contoh kasus agar mudah diikuti oleh pembaca awam sekalipun. Anda juga akan menemukan beragam contoh kuesioner, seperti Kuesioner Riset SWOT Balanced Scorecard Development Tool, Kuesioner OCAI, Kuesioner Riset SWOT, serta contoh kasus pengukuran risiko.\r\n\r\nAnda akan dipandu untuk menerjemahkan visi, misi, strategi, dan program korporat ke dalam seperangkat ukuran yang tepat. Semua ukuran tersebut disusun secara komprehensif dan terintegrasi dengan tujuan strategis, sasaran strategis, target, dan Key Performance Indicators.', 283, 'Freddy Rangkuti', '9786020307121', '2016', 'PT Gramedia Pustaka Utama', 2, 1, '2026-01-06 08:32:56'),
(72, '1767688853_1000185562.jpg', 'Bahasa Tubuh Dalam Pergaulan Sehari-hari', 'Buku berjudul \"Bahasa Tubuh dalam Pergaulan Sehari-hari\" karya Peter Clayton ini membahas tentang pentingnya bahasa tubuh di tempat kerja dan dalam interaksi sehari-hari. Buku ini memandu pembaca untuk memahami tanda-tanda non-verbal dan mengajarkan cara membuat gerakan atau respons yang tepat dalam berbagai situasi sosial. Secara keseluruhan, buku ini berfungsi sebagai panduan praktis untuk menginterpretasikan dan menggunakan komunikasi non-verbal secara efektif.', 161, 'Peter Clayton', '978-979-583-627-8', '2006', 'Karisma Publishing Grub', 2, 1, '2026-01-06 08:40:53'),
(73, '1767688858_WhatsApp Image 2026-01-06 at 15.40.04.jpeg', 'Pribadimu Profesimu', 'Kepuasan bekerja sebagian ditentukan oleh cocok tidaknya pekerjaan Anda dengan tipe kepribadian Anda. Apakah kepribadian Anda tepat untuk pekerjaan Anda saat ini, atau yang sedang Anda cari?\r\n\r\nPribadimu Profesimu mengajak Anda mengenal Tipe Ke pribadian berdasarkan empat pasang aspek: Extraversion (E) atau Introversion (I), Intuiti on (N) atau Sensing (S), Feeling (F) atau Thinking (T), Judging (J) atau Perceiving (P). Setelah menemu kan Tipe Kepribadian Anda di antara 16 kemungkinan, lihatlah bagian untuk Tipe Anda dan cari tahu hal-hal apa yang bisa membuat Anda puas dalam pekerjaan, kekuatan dan kelemahan Anda, serta berbagai pilihan profesi yang bisa cocok dengan Anda.\r\n\r\nTipe Kepribadian juga mengalami perkembangan sepanjang hidup, menjadi lebih utuh dan berimbang, dan membuat kita makin nyaman menggunakan aspek kepribadian yang berbeda . Buku ini juga menjelaskan pola perkembangan setiap tipe seiring bertambahnya usia, berikut pengaruhnya bagi kepuasan karier di berbagai tahap hidup Anda', 505, 'Paul D. Tieger, Barbara Barron, dan Kelly Tieger', '978-602-424-325-8', '2017', 'Kepustakaan Populer Gramedia', 2, 1, '2026-01-06 08:40:58'),
(74, '1767689165_1000185564.jpg', 'Blue ocean strategy = strategi samudra biru : menciptakan ruang pasar tanpa pesaing dan biarkan kompetisi tak lagi relevan', 'Buku berkerangka perubahan ini menantang perusahaan—besar maupun kecil, pemula maupun papan atas, publik maupun privat, berteknologi tinggi maupun rendah—untuk keluar dari status quo, menciptakan strategi masa depan yang gemilang, dan menerapkan penjauhan diri dari kompetisi dengan biaya rendah. Ia menekankan penciptaan ruang pasar yang belum ada pesaingnya, fokus pada penumbuhan permintaan dan gerak menjauh dari kompetisi, serta upaya memaksimalkan kesempatan sekaligus meminimalkan risiko.\r\nDengan menjungkalkan pemikiran tradisional tentang strategi, Kim dan Mauborgne telah memetakan “sebuah jalur baru dan berani untuk memenangi masa depan.” Mereka menawarkan enam prinsip yang dapat digunakan oleh setiap perusahaan untuk merumuskan dan menerapkan strategi samudra biru dengan sukses. Keenam prinsip itu menunjukkan cara merekonstruksi batas-batas pasar, berfokus pada gambaran besar, melampaui tuntutan yang ada, merancang rangkaian strategi dengan benar, mengatasi rintangan-rintangan organisasional, dan mengintegrasikan ekskusi ke dalam strategi.', 315, 'W. Chan Kim', '979-16-0117-8', '2007', 'PT Serambi Ilmu Semesta', 2, 1, '2026-01-06 08:46:05'),
(75, '1767689224_WhatsApp Image 2026-01-06 at 15.02.21.jpeg', '7 Keajaiban Rezeki Rezeki bertambah, nasib berubah, dalam 99 hari dengan otak kanan', '7 keajaiban rezeki berisi tentang bagaimana mempercepat rezeki, tentang keajaiban-keajaiban yang datang ketika kita meraih rezeki. Percepatan -percepatan dalam meraih rezeki ini melalui pendekatan-pendekatan Islami dan otak kanan. Disitulah keajaiban-keajaiban mulai terjadi, salah satunya adalah tentang bagaimana rezeki itu hadir melalui doa bidadari. Siapa bidadari Itu? Ibu, bahagiakan orang tua anda maka rezeki itu datang tak disangka-sangka, mintalah doa kepada kedua orang tua anda maka langit akan terguncang. Seandainya doa orang tua selaras dengan doa anda maka apa yang terjadi? doa anda akan mengguncang alam semesta. Rezeki yang tak disangka-sangka adalah rezeki otak kanan.', 192, 'Ippho Santosa', '978-979-27-6923-4', '2012', 'PT Elex Media Komputindo', 6, 1, '2026-01-06 08:47:04'),
(76, '1767690517_WhatsApp Image 2026-01-06 at 15.57.44.jpeg', 'Tarot Cara membaca dan menafsirkan', 'Tarot adalah seperangkat kartu bergambar (simbol) yang mengandung makna tertentu. Sebanyak 22 kartu Arcana Mayor dan 56 kartu Arcana Minor biasa dipakai sebagai alat bantu konsultasi tentang berbagai persoalan hidup, sekaligus untuk mengasah kecakapan intuitif.\r\nUntuk membaca dan menafsirkan Tarot, diperlukan latihan dan latihan hingga terbiasa. Versi dan variasi Tarot cukup beragam seperti Tarot Swiss, Herba, Scapini, Astrologi Zolar, Marseilles, dsb, namun pemaknaan untuk jenis kartu yang sama - meski berbeda versi - pada prinsipnya hasil atau kesimpulannya pun sama.\r\nPada umumnya Tarot digunakan untuk meramal. Pertanyaan sederhana yang praktis atau mungkin masalah yang lebih kompleks bisa dijawabnya. Tarot juga bisa membantu mengidentifikasikan setiap rintangan yang dihadapi.', 348, 'Annie Lionnet & Eden Gray', '9795015877', '2008', 'Dahara Prize', 6, 1, '2026-01-06 09:08:37'),
(77, '1767690692_1000185571.jpg', 'Hypno Learning : 1 Menit bikin Gila Belajar & Siap jadi Juara', 'Keyakinan bahwa belajar itu sulit dan terasa membosankan, menjegal banyak pelajar ke jurang minder, kecewa, atau bahkan putus asa. Buku HypnoLearning ini menghentikan keterpurukan prestasi para pelajar. Ketika kamu membaca dan berlatih mempraktikkan panduan di dalamnya, akan menjadikanmu terbiasa membuang keyakinan lama yang merugikan itu. Bisa-bisa kamu akan makin ketagihan belajar dan bermental juara. (Rio Purboyo, Trainer Pemberdaya Bakat)\r\n\r\n***\r\n\r\n\"Di dalam buku HypnoLearning dibeberkan habis tentang kekuatan impian, karena mimpi akan mengendalikan pikiran bawah sadar kita untuk bertindak agar impian kita terwujud. Puji syukur kepada Allah, sembah sujud kepada ayah atas didikan keras dan ibu yang sabar menuntun dan mendoakan. Pelukan hangat untuk Bunda Farida Yunita Sari yang mau berbagi air mata dan percaya kepada seorang Desa Apridini ketika orang lain ragu. Let\'s dreamin\'n make it come true. Semangatt!\"', 127, 'Farida Yunita Sari', '979-065-093-0', '2011', 'Visimedia', 2, 1, '2026-01-06 09:11:32'),
(78, '1767691056_WhatsApp Image 2026-01-06 at 15.55.09.jpeg', 'How to Build The Business Team', 'Langkah demi langkah membangun bisnis yang profit dan berkelanjutan bersama tim.  Sangat penting dimiliki untuk entrepreneur yang ingin membangun bisnis dan leader atau manager yang membawahi tim.\r\n\r\nProses penyusunan buku ini berakar dari banyaknya perusahaan yang baru dibangun, namun tidak dapat bertahan lama sehingga mengalami keruntuhan atau kegagalan. \r\n\r\nBuku ini berdasarkan dari pengalaman langsung penulis dalam membangun tim dan perusahaan.', 182, 'Teguh Wibawanto', '978-602-74074-1-6', '2016', 'PT Kubik Cakrawala Internasional', 2, 3, '2026-01-06 09:17:36');
INSERT INTO `buku` (`id_buku`, `cover`, `judul`, `resume`, `jumlah_halaman`, `penulis`, `isbn`, `tahun_terbit`, `penerbit`, `id_kategori`, `stok`, `created_at`) VALUES
(79, '1767691618_1000185593.jpg', 'Analisis Swot ; teknik membedakan kasus bisnis ; cara perhitungan bobot , ranting , dan OCAI', 'Keberhasilan suatu strategi yang telah ditentukan sangat bergantung pada seberapa besar strategi tersebut sesuai dengan perubahan lingkungan, persaingan, dan situasi organisasi. Buku yang membahas secara komprehensif teknik membedah kasus bisnis dengan menggunakan analisis SWOT ini sangat berguna untuk mengatasi masalah tersebut.\r\n\r\nDalam buku ini, langkah itu dimulai dengan analisis lingkungan eksternal perusahaan untuk mengidentifikasi faktor-faktor peluang dan ancaman, serta analisis lingkungan internal perusahaan untuk mengetahui faktor-faktor kekuatan dan kelemahan perusahaan. Langkah tersebut kemudian dilanjutkan dengan penggunaan model-model perencanaan strategis, seperti BCG Matrix, TOWS Matrix, GE Matrix, Space Matrix, Grand Strategy Matrix, dan Internal-External Matrix. Tujuan semua analisis itu adalah untuk menyusun strategi-strategi yang dapat diterapkan dalam menghadapi persaingan.\r\n\r\nKekuatan buku ini terletak pada pendekatan praktis dengan memberikan sebanyak mungkin contoh kasus riil di bidang bisnis berikut pembahasannya. Mereka yang akan mendapat banyak manfaat dari buku ini antara lain para mahasiswa fakultas ekonomi program studi manajemen dan magister manajemen; dewan direksi, direktur pengembangan bisnis, corporate secretary, maupun para manajer fungsional perusahaan; para konsultan bisnis; serta para praktisi dan peminat di bidang perencanaan strategis, baik yang bekerja pada perusahaan jasa maupun manufaktur.', 260, 'Freddy Rangkuti', '978 602 03 0652 6 0', '2016', 'Gramedia Pustaka Utama', 2, 1, '2026-01-06 09:26:58'),
(80, '1767692229_WhatsApp Image 2026-01-06 at 15.52.57.jpeg', 'Izin Beres Bisnis Sukses', 'Kalau bias aman kenapa harus pilih yang berisiko? Izin usaha yang lengkap menunjukkan profesionalitas usaha, sehingga surat-surat ini menjadi salah satu dokumen pokok bagi para pelaku usaha. Tentu saja mengurus perizinan usaha tidak bioleh dilewatkan dalam upaya membangun usaha yang mengakar kuat. Selain itu izin usaha merupakan persyaratan untuk memperoleh punjaman dari lembaga keuangan atau bank. Izin usaha juga mendukung kemajuan dalam melakukan kegiatan bisnis. Kemampuan perusahaan membangun relasi yang lebih luas merupakan keuntungan penting lainnya dari kepemilikan izin usaha. 77 usaha dalam buku ini dibahas secara mendetail beserta jenis perizinan sekaligus prosedur mendapatkannya. Selain legalitas, usaha Anda membutuhkan pengakuan di antara sesama pelaku bisnis. Maka, kami juga menyertakan persyaratan keanggotaan organisasi profesi sesuai bidang usaha untuk semakin mendukung bisnis yang Anda jalankan.', 220, 'Kian Goenawan', '978-979-17695-5-6', '2008', 'Pustaka Grhatama', 2, 1, '2026-01-06 09:37:09'),
(81, '1767767094_WhatsApp Image 2026-01-07 at 13.18.24.jpeg', 'Building WOW Indonesia Tourism and Creative Industry', 'Kepariwisataan dan ekonomi kreatif merupakan potensi luar biasa besar yang dimiliki Indonesia. Negara ini memiliki sekitar 17.100 pulau, 300 suku dan etnis, dan lebih dari 700 bahasa daerah. Semua model wisata ada dan bisa dikembangkan, mulai dari wisata yang mengandalkan keindahan dan kekayaan alam hingga keberagaman sosial-budaya. Belum lagi, potensi dari industri kreatif yang terus berkembang di negara ini dipastikan juga bisa menarik wisatawan datang ke tanah air. Tidak berlebihan bila dikatakan kepariwisataan bisa menjadi tumpuan utama dalam memperoleh devisa negara di masa mendatang.', 221, 'Sapta Nirwandar', '978-602-03-0875-3', '2014', 'PT Gramedia Pustaka Utama', 2, 1, '2026-01-07 06:24:54'),
(82, '1767767565_1000185986.jpg', 'Bacakilat kiat membaca 1 halaman perdetik', 'Membaca merupakan sebuah cara untuk bertumbuh secara personal. Bila diumpamakan kesehatan, Anda tidak bisa menjaga atau meningkatkan kesehatan Anda dengan meminta orang lain berolahraga. Begitu pula halnya, Anda tidak bisa meminta orang lain membaca untuk pertumbuhan diri Anda.\r\n\r\nDalam buku Bacakilat ini Anda akan dibimbing langkah demi langkah untuk menguasai teknik Bacakilat, yang terdiri atas dari Tinjauan awal, Bacakilat, dan Aktivasi. Dalam langkah Bacakilat, Anda mengunduh semua isi buku (pengetahuan) langsung ke Memori Jangka Panjang Anda dan pengetahuan itu bertahan selamanya di sana.', 242, 'Agus Setiawan', '978-979-22-5987-2', '2010', 'Gramedia Pustaka Utama', 2, 1, '2026-01-07 06:32:45'),
(83, '1767767671_WhatsApp Image 2026-01-07 at 13.21.15.jpeg', 'Creating & Sustaining Brand Equity', 'Beberapa brand ternama juga terbukti melanggar etika dan menjadi penyebab krisis global, menyebabkan pemutusan hubungan kerja, dan menyebabkan banyak orang kehilangan tabungan seumur hidup mereka. Akan tetapi, beberapa brand menunjukkan social leadership karena menggunakan potensinya untuk memberikan inspirasi perubahan sosial dan membentuk pandangan dan sikap masyarakat kepada suatu isu kemasyarakatan tertentu.', 165, 'Ike Janita Dewi, Ph.D', '9793485760', '2009', 'Amara Books', 2, 1, '2026-01-07 06:34:31'),
(84, '1767768164_1000185988.jpg', 'Rahasia Belajar Hipnotis Instant Dan Aplikasi Hipnotis Praktis : Turbo Hipnotis', 'Andai manusia selama hidupnya hanya menggunakan 1--5% dari kemampuan otaknya sehingga lebih dari 95% talenta yang diberikan Tuhan mubazir, terkubur bersama jasad manusia.Hipnotis, sebagai ilmu pengetahuan, belum lama berkembang dan tidak jarang sampai sekarang pun masih banyak orang yang menganggap hipnotis adalah sesuatu yang nonilmiah. Namun, dalam sejarah perkembangan ilmu hipnotis justru para dokter-lah yang banyak berjasa. Dengan kemampuan hipnotis, yang bisa kita peroleh dengan mempelajarinya, kita bisa mengerti, menjelaskan, dan mengendalikan fenomena seperti: gangguan emosi, luka batin, histeria, penyembuhan rohani, fobia, efek plasebo obat, khasiat jimat, kebiasaan-kebiasaan buruk seperti merokok, mengonsumsi narkoba, mengosumsi alkohol, dan lain sebagainya.Buku ini sangat baik dan berbeda dari buku-buku hipnotis lainnya karena bisa dijadikan sebagai buku ajar.', 288, 'SUWANDI, Awie', '978-979-22-5887-5', '2010', 'Gramedia Pustaka Utama', 2, 1, '2026-01-07 06:42:44'),
(85, '1767769296_WhatsApp Image 2026-01-07 at 13.50.51.jpeg', 'SELLING WITH CHARACTER', '-18 Prinsip Keberhasilan di Era Horizontal dalam Membangun Merek yang Dicintai dan Dibela Pelanggan\r\n\r\n-Cerita Keberhasilan di Era Horizontal dalam Membangun Merek yang Dicintai dan Dibela Pelanggan', 192, 'Hermawan Kartajaya & Ardhi Ridwansyah', '978-979-22-7895-8', '2013', 'Gramedia Pustaka Utama', 6, 1, '2026-01-07 07:01:36'),
(86, '1767769412_1000186015.jpg', '8 Intisari Resep Kaya Ala Orang Cina', 'Buku ini berfokus pada filosofi hidup dan strategi-strategi bisnis yang telah lama diterapkan oleh masyarakat Cina untuk mencapai kesuksesan. Dewi Shinta Halim menguraikan delapan resep atau intisari yang mencakup aspek-aspek penting seperti cara mengelola uang, memilih peluang bisnis, pentingnya jaringan atau koneksi, serta cara berpikir yang tepat untuk mencapai kemakmuran. Setiap bab membahas satu intisari yang ditujukan untuk membantu pembaca memahami dan mengimplementasikan prinsip-prinsip ini dalam kehidupan sehari-hari mereka.', 114, 'Dewi Shinta Halim, MM,', '978-602-96489-3-5', '2020', 'Chivita Books', 2, 1, '2026-01-07 07:03:32'),
(87, '1767769874_WhatsApp Image 2026-01-07 at 13.53.22.jpeg', 'Penjelasan Hasil Tes STIFIn', 'Dalam buku ini, Farid Poniman menjelaskan bagaimana hasil tes STIFIn dapat membantu individu memahami kecerdasan dominan mereka, yang pada gilirannya memengaruhi cara belajar, berinteraksi, dan memilih profesi yang sesuai dengan potensi genetik mereka. Pemahaman ini bertujuan untuk meningkatkan efektivitas pribadi dan profesional dengan menyesuaikan aktivitas dan lingkungan dengan tipe kecerdasan masing-masing.', 92, 'Farid Poniman', '-', '2011', 'PT STIFIn Fingerprint', 2, 2, '2026-01-07 07:11:14'),
(88, '1767770255_WhatsApp Image 2026-01-07 at 13.50.50.jpeg', 'Tuhan, Inilah Proposal Hidupku (Edisi Revisi)', 'Banyak orang berkata hidup itu mengalir saja seperti air, toh nanti akan sampai ke laut juga. Benarkah? Tidak semua air kalau dibiarkan akan mengalir ke laut. Seperti air, aliran hidup kita pun, menurut Jamil Azzaini, harus diarahkan melalui sebuah proposal hidup. Ia mencontohkan dirinya yang menyusun sendiri proposal hidupnya untuk sekian tahun ke depan, termasuk capaian dan lompatan-lompatan hidup yang akan dituju. Seterperinci mungkin, sedetail mungkin, sedemikian rupa sehingga arah hidup menjadi jelas. Proposal itu dibuat untuk menuntunnya menggapai prestasi tertinggi yang bisa dibanggakan di hadapan Allah.\r\n\r\n\r\nAnda tidak akan mampu meraih keberhasilan hidup bila menyerahkan hidup Anda kepada orang lain. Anda-lah yang menentukan hidup Anda. Anda-lah yang harus menjalani hidup Anda sendiri. Untuk itu, Anda perlu membuat sebuah proposal hidup sebagai kompas hidup Anda. Jamil akan membantu memberi peta jalan, tapi Anda-lah yang harus mengendarai mobilnya. Jamil akan menuntun Anda melalui tahap demi tahap, tapi Anda-lah yang harus berjalan ke tempat yang dituju. Jika Anda mengerjakannya dengan sungguh-sungguh, imbalannya akan sangat besar untuk hidup Anda.', 106, 'Jamil Azzaini', '978-602-03-1250-7', '2015', 'PT Gramedia Pustaka Utama', 3, 1, '2026-01-07 07:17:35'),
(89, '1767770340_1000186028.jpg', 'Mitos dan Fakta Kesehatan 2', 'Buku ini juga menawarkan solusi kesehatan yang menitikberatkan pada tindakan pencegahan dan perawatan (preventif dan suportif); berbeda dengan metode kesehatan\r\nkonvensional yang lebih menekankan pada langkah-langkah kuratif atau pengobatan. Hal ini merupakan sesuatu yang bagi kita mungkin masih asing, meski di berbagai negara\r\nmaju telah diterima sebagai bagian dari ilmu kesehatan dan kedokteran umum.\r\nLanjutan dari buku Mitos dan Fakta Kesehatan Erikar Lebang yang dipetik dari rangkaian kicauan Twitter antara tahun 2012 dan 2013. Setelah melakukan langkah edukasi dalam bukunya yang pertama, kini Erikar melanjutkan pembicaraan pada level lebih tinggi, meski tetap mudah dibaca, dipahami, dan diaplikasikan, seperti umumnya sifat edukasi pada media sosial berbasis micro blogging.', 338, 'Erikar Lebang', '978-979-709-849-0', '2015', 'Kompas Penerbit Buku', 2, 1, '2026-01-07 07:19:00'),
(90, '1767770509_WhatsApp Image 2026-01-07 at 13.55.18.jpeg', 'From Zero to Million', 'Zero to Million, kalo kalian search di Google mungkin yang kalian dapat setidaknya berisi “Bagaimana cara mendapatkan jutaan dalam waktu 12 bulan”, atau bisa sedikit agak lebih rumit seperti “Bagaimana menjalankan marketing yang tepat untuk target market Anda”. Tapiii, buku ini akan memberikan insight yang berbeda.\r\n\r\nBuku ini akan membawa kalian menjadi lebih dekat dengan diri kalian, mengetahui potensi-potensi yang mungkin belum sempat kalian temukan, beserta resep-resep agar kalian bisa menjadikan kekurangan tantangan yang ada pada diri kalian menjadi suatu hal yang sangat mungkin ditaklukkan. Membantu kalian menentukan apakah kalian lebih cocok menjadi seorang professional, entrepreneur, or both of them.', 116, '(Cici) Esti Nalurani, S.Sos, MM', '9786230024801', '2025', 'Elex Media Komputindo', 2, 1, '2026-01-07 07:21:49'),
(91, '1767770724_1000186029.jpg', 'Buku Putih TikTok Affilate: Strategi Cepat meraup Untung Berlipat dari Tiktok Affilate', 'Buku Putih TikTok Affiliate yang ditulis oleh Suwandi Baskara dan diterbitkan oleh Ranah Buku. Buku ini merupakan panduan belajar super mudah dari nol bagi siapa saja yang ingin memulai dan mendalami program afiliasi TikTok. Fokus utama buku ini adalah menyajikan strategi cepat untuk meraup untung berlipat dari TikTok Affiliate, memberikan wawasan dan langkah-langkah praktis bagi pemula untuk berhasil dalam ranah tersebut', 119, 'Suwandi Baskara', '9780000000002', '2023', 'Ranah Buku', 2, 0, '2026-01-07 07:25:24'),
(92, '1767771856_WhatsApp Image 2026-01-07 at 14.29.20.jpeg', 'PERANG EROPA', 'Tiga jilid buku berjudul “Perang Eropa” karya P.K. Ojong ini merupakan kompilasi dari serial tulisannya yang pernah dimuat di majalah mingguan Star Weekly (Djakarta) pada tahun 1950-an. P.K. Ojong pernah menuangkan sebagian kecil dari seri tulisannya dalam bentuk buku tipis dua jilid, yang diterbitkan PT Saka Widya, Djakarta, pada 1962 dan 1963. Semua dokumentasi ini dikumpulkan oleh editor buku, RB Sugiantoro.\r\n\r\nBuku yang diterbitkan Penerbit Buku Kompas ini diberi pengantar oleh Dr CPF Luhulima dan Dr Ninok Leksono (saat itu pengajar mata kuliah Sejarah Dunia Modern di Jurusan Hubungan Internasional FISIP UI dan Redaktur Senior Kompas).\r\n\r\nBuku jilid I ini mengisahkan awal dari pecahnya peperangan di Eropa hingga pendaratan Sekutu di Afrika Utara. Sedang jilid II akan memuat kisah peperangan selanjutnya, dari pendaratan di Italia, D-Day di Normandia, kekalahan Jerman di Front Timur, hingga runtuhnya Nazi (The Third Reich) yang oleh Adolf Hitler diimpikan akan berusia 1.000 tahun!', 590, 'P.K.Ojong', '9786024125981', '2018', 'Penerbit Buku Kompas', 6, 1, '2026-01-07 07:44:16'),
(93, '1767771947_1000186037.jpg', 'Selamat tinggal Indonesia sebuah pengantar', 'Buku berjudul \"Selamat Tinggal \'Indonesia\' Sebuah Pengantar\" membahas pentingnya sebuah nama, khususnya nama \"Indonesia\", yang harus benar, baik, dan dapat dipertanggungjawabkan arti serta sejarahnya. Penulis buku ini, melalui wacana mendalam, mengajak pembaca untuk merenungkan kembali sejarah nama negara dan menyajikan tujuh kaidah nama yang dapat diaplikasikan dalam kehidupan sehari-hari, seperti untuk menamai anak, keluarga, perusahaan, dan kegiatan lainnya. Teks ini juga menyinggung momen-momen \"selamat tinggal\" dalam kehidupan, seperti akhir bulan Ramadhan, kelulusan mahasiswa, dan kepulangan jemaah haji dari Tanah Suci, untuk mengantar wacana pentingnya sebuah nama.', 153, 'Adiwana, T. Chandra', '979258630X', '2007', 'Nurrussabirin', 6, 1, '2026-01-07 07:45:47'),
(94, '1767772241_WhatsApp Image 2026-01-07 at 14.30.05.jpeg', 'BALI DALAM DUA DUNIA', '-', 202, 'Urs Ramseyer & Gusti Raka Panji Tisna', '9789799568151', '2003', 'Matamerabook', 6, 1, '2026-01-07 07:50:41'),
(95, '1767772510_1000186038.jpg', 'Ekspedisi Bengawan Solo kehancuran peradaban sungai besar: laporan jurnalistik Kompas', 'Bengawan Solo lebih dari sekadar lagu yang melegenda. Sungai terbesar dan terpanjang di Pulau Jawa tersebut, saat ini menghadapi permasalahan yang sangat kompleks. Kerusakan ekologi yang parah: banjir besar di musim hujan dan kekeringan di musim kemarau.rnBengawan Solo menjadi saksi bisu bagaimana manusia Indonesia memperlakukan secara ironis sumber kehidupan utamanya: air. Manusia begitu bergantung pada Bengawan Solo, tetapi pada saat yang bersamaan mereka merusaknya.rnrnEkspedisi Bengawan Solo Kompas memotret secara mendasar masalah-masalah sungai tersebut sedalam mungkin dari sejarahnya, bagaimana peran manusia di sekitar sungai, apa manfaat yang diperoleh dari sungai, hingga kerusakan yang diakibatkan oleh ulah manusia di sekitar sungai.', 274, 'Laporan Jurnalistik Kompas', '9789797093907', '2008', 'Kompas', 6, 1, '2026-01-07 07:55:10'),
(96, '1767772636_WhatsApp Image 2026-01-07 at 14.28.51.jpeg', 'Seribu Tahun Cahaya', 'Hmm…jujur aku menarik nafas panjaaaaaaaaang setelah menuntaskan “tugas mulia” membaca kitab ini (kitab yang lebih manjur daripada kitab primbon,kweeek). Mungkin rasa lega para antariksawanti yang selamat dari zarah belum sebanding dengan rasa lega yang kualami saat ini. Gilaaa bayangin aja, selama 245 lembar, aku harus bertualang ke alam bebas yang tidak jelas juntrungane. Begitu banyak pengorbanan untuk bisa memahami apa maksud Si’mad Soleh (jenis nama yang tidak jauh dari bau soto) dalam membuat fiksi yang uaneeh ini. Aku harus rela darahku naik turun (prosotan kaleee, emang ada ya merosot naik?he..) membayangkan para antariksawanti yang ‘sok penting’ itu melaju menembus cakrawala untuk sowan ke planet yang gak ada dalam pelajaran fisika itu,- Sepanjang membaca novel ini, beberapa kali aku mengucapkan Amiiiiiiiiin, Karena banyak juga khayalan yang tositip bagi negeriku tercinta, mbak INA ini…jadi serasa ikut merasakan bagaimana jungkir baliknya para guru n stake holder-nye saking senangnya kalau benaran 30% anggaran negara dialokasikan buat pendidikan, wuiiiih, beneran terima rupiah deeeh, bukan uang yen … lagi. Jadi serasa ikut menikmati senyum mbah Maridjan dan mbah Surip kalau beneran anggota DPR tidak akan menuntut gaji lagi, swear pasti mbah Surip rela nggendong Yusuf Emir Faizal, Bulyan Royan, Al Amin Nur Nasution, de el el untuk tobat dengan bersemedi di pekarangan rumah mbah Maridjan yang rosaa rossa itu, I loph yu puuull dehh, ha ha ha ha ha ha. Novel ini merupakan perpaduan khayalan dan realitas.', 246, 'Mad Soleh', '978-979-19442-0-5', '2009', 'Pustaka Bimasakti', 3, 1, '2026-01-07 07:57:16'),
(97, '1767772699_1000186045.jpg', 'Ekspedisi Tanah Papua', 'Memotret dari dekat kehidupan masyarakt dan\r\nalam Papua. memberikan pandangan dan catatan baru perihal manusia dan\r\nkemanusiaan yang terpinggirkan di pulau dengan sumber alam yang\r\nmelimpah. Dilengkapi foto-foto indah dan tulisan yang menggugah nurani,\r\nbuku ini mendekatkan Papua yang kaya tetapi bersahaja kepada kita.\r\nKhususnya, mereka yang berjiwa petualang, mengambil keputusan di\r\npemerintah maupun swasta, hingga penikmat kajian sosiologi, antropologi,\r\nseni dan budaya.', 293, 'Laporan Jurnalistik Kompas', '978-979-709-389-1', '2009', 'Kompas', 6, 1, '2026-01-07 07:58:19'),
(98, '1767773419_Hipnoterapi.jpeg', 'Melakukan Hipnoterapi Agar Daya Ingat Anda Sekuat Cakram', 'Buku “Melakukan Hipnoterapi Agar Daya Ingat Anda Sekuat Cakram!” membahas bagaimana hipnoterapi dapat dimanfaatkan untuk meningkatkan daya ingat, konsentrasi, dan kemampuan belajar dengan cara mengoptimalkan pikiran bawah sadar.', 179, 'As\'adi Muhammad', '978-602-978-474-9', '2011', 'Diva Press', 2, 1, '2026-01-07 08:10:19'),
(99, '1767773953_WhatsApp Image 2026-01-07 at 13.50.50.jpeg', 'Franchise : Anda Mau Memfranchisekan Usaha Atau Beli Franchise? Wajib Baca Buku Ini', 'Buku “Anda Mau Memfranchisekan Usaha Atau Beli Franchise...?” merupakan buku edukasi bisnis yang membahas secara menyeluruh dunia waralaba (franchise), khususnya bagi calon pengusaha yang masih ragu apakah lebih baik memfranchisekan usaha sendiri atau membeli franchise yang sudah ada.', 221, 'Redaksi Majalah Info Franchise', '978-979-16531-2-1', '2009', 'Jakarta : Info Franhise Pubishing', 2, 1, '2026-01-07 08:19:13'),
(100, '1767773998_1000186056.jpg', 'Ebook Mereka Bilang Di Sini Tidak Ada Tuhan: Suara Korban Tragedi Priok', 'BUKU ini ditulis berdasarkan pengalaman pribadi melalui metode penulisan langsung oleh korban dan keluarga korban selama Januari - April 2004. Selain itu juga dibantu melalui metode wawancara yang dilakukan oleh Kontras.\r\n\r\nBuku ini ditujukan bagi masyarakat luas agar bisa memahami peristiwa Tanjung Priok yang sebenarnya. Termasuk penderitaan dan harapan-harapan korban dan keluarga korban, di samping munculnya berbagai intervensi ber- bagai pihak untuk memetieskan dan mengabur- kan fakta kasus Tanjung Priok. Selain itu, buku ini juga ditujukan kepada para jaksa penuntut umum, majelis hakim dan seluruh aparat hu-kum untuk memberikan fakta yang sebenarnya di luar timbulnya berbagai fakta-fakta yang ter- ungkap di persidangan. Lebih jauh, buku ini diharapkan dapat membuka kebenaran akan peristiwa Tanjung Priok sebagai bagian dari sejarah Indonesia.', 195, 'S.D.,Subhan & Gunawan, Fx Rudy(ed.)', '979-3600-28-4', '2004', 'GagasMedia', 6, 1, '2026-01-07 08:19:58'),
(101, '1767774209_WhatsApp Image 2026-01-07 at 15.10.27.jpeg', 'LaTahzan Jangan Bersedih', 'La Tahzan\r\nJangan bersedih!\r\nDr. `Aidh al-Qarni\r\n\r\nSebagai salah satu buku kategori pencerahan hati (an-nafsu al-muthma`innah), Lâ Tahzan menawarkan terapi yang lebih dekat dengan al-Qur`an dan Sunah, ketimbang renungan-renungan reflektif semata. Lâ Tahzan menjadi buku terlaris di Timur Tengah karena sejak cetakan pertamanya (th 2001), buku ini telah terjual lebih dari 1 juta eksemplar.\r\n\r\nBuku ini telah melambungkan nama penulisnya, Dr. `Aidh al-Qarni, seorang doktor dalam bidang hadis yang hafiz Qur`an, ribuan hadis, dan juga ribuan bait syair Arab kuno hingga modern. Dalam usianya yang masih sangat muda, ia telah menjadi penulis paling produktif di Saudi Arabia saat ini.\r\n\r\nDi Indonesia, buku yang Anda pegang ini mendapat sambutan luar biasa dan telah terjual puluhan ribu eksemplar.', 567, 'Dr. \'Aidh al-Qarni', '979-3715-05-7', '2019', 'Qisthi Press', 6, 1, '2026-01-07 08:23:29'),
(102, '1767774463_1000186057.jpg', 'Surabaya Punya Cerita Vol. 2 1/2', '“Kecintaan pada kota kelahiran bisa diekspresikan lewat ragam cara. Namun, tiada cara yang lebih ampuh selain merekamnya melalui aksara. Ia bisa direproduksi dan menjangkau antarjarak geografis. Melalui tulisan pun akan lebih abadi. Apa yang ditempuh oleh Dhahana Adi melalui “Surabaya Punya Cerita” adalah bukti cinta itu. Mencintai dengan kongkret, bukan sekadar wacana.”', 211, 'Dhahana Adi', '978-602-3091-28-7', '2015', 'Indie Book Corner', 6, 1, '2026-01-07 08:27:43'),
(103, '1767774562_covHTM-159.jpg', 'Melampaui BATAS LEADERSHIP dengan COACHING', 'Buku ini menjelaskan bahwa pemimpin masa kini tidak cukup hanya memberi instruksi, tetapi harus mampu memberdayakan, membimbing, dan mengembangkan potensi tim melalui teknik coaching. Pembahasan mencakup perubahan paradigma kepemimpinan, peran leader as coach, prinsip dasar coaching, serta teknik bertanya dan mendengarkan secara efektif agar anggota tim mampu menemukan solusi dan bertanggung jawab atas tindakannya sendiri.', 200, 'Al Falaq Arsendatama', '978-602-74786-1-9', '2016', 'PT. Alkems Diksi Tee', 2, 1, '2026-01-07 08:29:22'),
(104, '1767774772_WhatsApp Image 2026-01-07 at 15.11.04.jpeg', 'Rasulullah\'s Business School', 'Buku ini akan menjawab pertanyaan-pertanyaan diatas. BukuRasulullah Business Schoolmengemukakan tentang kewirausahaan Rasulullah Shallallaahu \'Alaihi wa Sallam. Beliaulah guru moral seluruh umat manusia. Membaca buku ini, pembaca akan tergiring, termotivasi menjadi entrepreneur sukses. Tidak hanya itu, namun juga tertuntun menjadi pengusaha sukses yang shaleh. Di dalam buku ini, kita akan memahami bahwa Rasulullah Shallallaahu \'Alaihi wa Sallam. Merupakan motor dan kekuatan perubahan wirausahawan andal, dan pemimpin yang tak terkalahkan.\r\n\r\nBuku ini ditulis dengan bahasa yang ringan sehingga mudah dicerna, menjelaskan tarikh perniagaan Muhammad Shallallaahu \'Alaihi wa Sallam. Sehingga kaum muda dapat mengaplikasikan dengan kemampuannya. Selain itu buku ini mengajak untuk meneladani keprobadian Rasulullah Shallallaahu \'Alaihi wa Sallam, dalam membangun kerajaan bisnis.', 546, 'Ustadz Rich, PHD. & Prof. Laode, PH.D', '9786021487211', '2014', 'Ihwan Publishing House', 2, 1, '2026-01-07 08:32:52'),
(105, '1767774917_9786026181602_9786026181602.jpg', '3D MARKETING, 3 Langkah Agar Bisnis Eksis Dan Laris', 'Buku ini tidak sekadar berisi teori, tetapi juga kisah pengalaman penulis serta contoh penerapan konsep pemasaran dalam konteks nyata usaha kecil dan menengah. Tujuannya adalah agar bisnis tidak hanya ada (eksis), tetapi juga laris di pasar dengan strategi yang terstruktur dan jelas.', 212, 'Faizal Alfa', '978-602-61816-0-2', '2017', 'BERANDA', 2, 0, '2026-01-07 08:35:17'),
(106, '1767775803_WhatsApp Image 2026-01-07 at 15.08.23.jpeg', 'The Story Of The Other Wise Man', 'Cerita ini adalah legenda Kristen imajiner tentang orang Majus keempat bernama Artaban. \r\nArtaban adalah orang Majus yang tidak berhasil bertemu dengan bayi Yesus di Betlehem. \r\nDia mengorbankan hartanya bagi mereka yang menderita selama perjalanannya mencari Yesus. \r\nKisah ini dikenal sebagai refleksi iman tentang kasih dan pengorbanan. \r\nCerita ini pertama kali diterbitkan pada tahun 1896.', 77, 'Henry Van Dyke', '-', '1995', 'Harper & Brother', 6, 1, '2026-01-07 08:40:28'),
(107, '1767775456_WhatsApp Image 2026-01-07 at 15.43.02.jpeg', '(New Generation Development), From Campuss To Business', 'Buku From Campus to Business membahas transisi mahasiswa dari dunia kampus ke dunia bisnis dan kewirausahaan. Isinya berfokus pada pengembangan mindset, mental, dan keterampilan praktis agar generasi muda tidak hanya berorientasi menjadi pencari kerja, tetapi juga pencipta lapangan kerja.', 152, 'Esti Nalurani, S. Sos. CEC., CHt', '978-602-51114-1-9', '2017', 'PT. Literia Mediatama Anggota IKAPI', 2, 1, '2026-01-07 08:44:16'),
(108, '1767857003_1000186357.jpg', 'Cara Mudah Menguasai Bahasa Jepang', 'Buku ini merupakan salah satu solusi yang tepat untuk menguasai bahasa Jepang dengan cepat dan mudah, karena mengulas langkah-langkah praktis belajar bahasa Jepang.', 203, 'Khanif Muhammad', '979-775-109-0', '2011', 'IndonesiaTera', 2, 1, '2026-01-08 07:23:23'),
(109, '1767858482_1000186402.jpg', 'Teori-Teori Psikologi', 'TEORI – TEORI PSIKOLOGI ini terdapat 15 pembahasan. Dimana di dalam pembahasan – pembahasan tersebuut bersangkutan atau berkaitan dengan ranah psikologi yang dimana ranah psikologi tersebut membahas tentng diri individu itu berkaitan dengan konsep diri, control diri, kepercayaan diri, harga diri, penyesuaian diri, pengelolaan diri, pusat kendali, efikasi diri, motivasi intrinsic, optimisme, kreativitas, kepribadian Big Five, kecemasan, prokrastinansi akademik dan religiusitas. Dalam setiap unit terdapat banyak kosa kata yang berkaitan dengan ilmu psikologis seperti alam bawah sadar, alam prasadar, alam sadar, alam tidak sadar dan lain – lain beserta isinya dalam bahasa Indonesia yang terkumpul dalam “indeks”. Kosa kata ini membantu pembaca untuk mengenal istilah – istilah yang banyak diantaranya digunakan dalam ilmu psikologi saja, sehingga memudahkan pembaca memahami informasi yang terdapat dalam artikel setiap unit. Penggunaan bahasa yang simple memudahkan pembaca walaupun pembaca tersebut belum mengerti tentang istilah – istilah psikologis. Kalimatnya yang mudah dicerna dan dapat digambarkan dlam kehidupan. Pemakaian bahasa dalam buku ini sudah sesuai dengan EYD (Ejaan Yang Disempurnakan) dan bahasanya mudah dipahami bagi pembaca meskipun pembaca tersebut bukan dari kalangan psikologi.', 201, 'M. Nur Ghufron &  Rini Risnawita S', '978-979-25-4708-5', '2004', 'Ar-Ruzz', 6, 1, '2026-01-08 07:48:02'),
(110, '1767858767_1000186403.jpg', 'Kamus Populer; Jepang – Indonesia, Indonesia – Jepang', 'Kamus ini dilengkapi dengan :\r\nSatuan Bunyi Bahasa Jepang\r\nDaftar Huruf Hiragana dan Perubahannya\r\nDaftar Huruf Katakana dan Perubahannya\r\nCara Pelafalan Bahasa Jepang\r\nRibuan entri yang disertai dengan huruf Hiragana, Katakana, Kanji dan Pelafalannnya, beserta arti kata\r\nContoh pemakaian kata dalam kalimat', 660, 'Sudjianto, dkk', '602-8389-30-7', '2013', 'RuangKata', 6, 0, '2026-01-08 07:52:47'),
(111, '1767859226_1000186404.jpg', 'Shalat Memang Ajaib', 'Anda mengidap salah satu jenis penyakit kelas \'kakap\': jantung, kanker,stroke,atau tekanan darah tinggi? jika ya, sebaiknya anda rajin melaksanakan shalat wajib dan sunah.', 110, 'Ahmad bin Salim Baduwailan', '-', '2008', 'Az-Zahra Mediatama', 6, 1, '2026-01-08 08:00:26'),
(112, '1767859547_1000186413.jpg', 'Tuntunan Shalat Fardhu dan Sunnah ; Panduan Ibadah Muslim Sesuai Teladan Rasulullah SAW', 'Shalat merupakan ibadah yang istimewa bagi umat Islam. Rasulullah saw menerima perintah shalat ini langsung dari Allah Swt. ketika di-mi’raj-kan ke Sidratul Muntaha tanpa perantara Malaikat Jibril. Karena itu, sebagai seorang muslim kita harus mengetahui bagaimana seharusnya kita mengerjakan kewajiban shalat yang istimewa ini sesuai tuntunan Rasulullah saw.\r\nBuku ini menghadirkan pembahasan supermudah dan lengkap tentang shalat', 225, 'Ahmad Rifa\'i', '9780000000002', '2023', 'Ranah Buku', 2, 1, '2026-01-08 08:05:47'),
(113, '1767859960_1000186414.jpg', 'Dahulukan Adab Sebelum Ilmu', 'Buku ini berjudul Adab sebelum Ilmu yang ditulis oleh Nashif Musthafa Al-Ghiffari. Secara spesifik, buku ini membahas tentang pentingnya mendahulukan adab (etika atau akhlak mulia) di atas ilmu pengetahuan.', 142, 'Al-Ghiffari, Nashif Musthafa', '978-623-09-0290-1', '2022', 'Ranah Buku', 6, 0, '2026-01-08 08:12:40');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int NOT NULL,
  `nama_kelas` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(2, 'Edukasi'),
(3, 'Novel'),
(4, 'Komik'),
(6, 'Referensi Umum');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int NOT NULL,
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
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_peminjaman` int NOT NULL,
  `nama_user` varchar(100) NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `id_siswa` int DEFAULT NULL COMMENT 'ID siswa jika peminjam adalah siswa',
  `id_buku` int NOT NULL,
  `jumlah_pinjam` int DEFAULT '1',
  `tanggal_pinjam` date NOT NULL,
  `batas_pengembalian` date DEFAULT NULL,
  `denda` int DEFAULT '0',
  `total_denda` int DEFAULT '0',
  `biaya_sewa` int DEFAULT '0',
  `sudah_dibayar` int DEFAULT '0',
  `total_bayar` int DEFAULT '0',
  `total` int DEFAULT '0',
  `tanggal_kembali` date DEFAULT NULL,
  `status` enum('Dipinjam','Dikembalikan') DEFAULT 'Dipinjam',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id_peminjaman`, `nama_user`, `no_telp`, `alamat`, `jenis_kelamin`, `id_buku`, `jumlah_pinjam`, `tanggal_pinjam`, `batas_pengembalian`, `denda`, `total_denda`, `biaya_sewa`, `sudah_dibayar`, `total_bayar`, `total`, `tanggal_kembali`, `status`, `updated_at`) VALUES
(2, 'Raihan', '089127382141', 'Perumahan istana aloha blok c no 5', 'Laki-laki', 59, 1, '2026-01-05', '2026-01-12', 0, 16000, 0, 500, 0, 15500, NULL, 'Dipinjam', '2026-01-20 02:39:54'),
(3, 'Anggi Riantika', '089188888812', 'Jalan Wonoayu No.74 Surabaya', 'Perempuan', 70, 1, '2026-01-07', '2026-01-14', 0, 12000, 0, 0, 0, 12000, NULL, 'Dipinjam', '2026-01-20 02:39:54'),
(4, 'Nizar Farizin', '082141001340', 'Jl. Amir Mahmud V Gunung Anyar', 'Laki-laki', 27, 1, '2026-01-07', '2026-01-14', 0, 12000, 0, 0, 0, 12000, NULL, 'Dipinjam', '2026-01-20 02:39:54'),
(5, 'raichan', '088234569870', 'Sedati Juanda', 'Perempuan', 105, 1, '2026-01-07', '2026-01-14', 0, 12000, 0, 0, 0, 12000, NULL, 'Dipinjam', '2026-01-20 02:39:54'),
(6, 'Rey', '08931284792', 'Sidoarjo', 'Laki-laki', 110, 1, '2026-01-11', '2026-01-18', 0, 4000, 0, 0, 0, 4000, NULL, 'Dipinjam', '2026-01-20 02:39:54'),
(7, 'Rafli Anggoro', '08912345678', 'Sidoarjo', 'Laki-laki', 113, 1, '2026-01-13', '2026-01-20', 0, 0, 0, 0, 0, 0, NULL, 'Dipinjam', '2026-01-13 08:44:48'),
(8, 'Adeliyah', '0812345678', 'Jalan I gusti ngurah rai gang sempit no 6', 'Perempuan', 91, 1, '2026-01-20', '2026-01-27', 0, 0, 0, 0, 0, 0, NULL, 'Dipinjam', '2026-01-20 02:45:13');

--
-- Triggers `peminjaman`
--
DELIMITER $$
CREATE TRIGGER `after_insert_peminjaman` AFTER INSERT ON `peminjaman` FOR EACH ROW BEGIN
    INSERT INTO statistik_buku (id_buku, total_dipinjam)
    VALUES (NEW.id_buku, 1)
    ON DUPLICATE KEY UPDATE total_dipinjam = total_dipinjam + 1;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `pengunjung`
--

CREATE TABLE `pengunjung` (
  `id_pengunjung` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(15) NOT NULL,
  `tanggal_kunjungan` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengunjung`
--

INSERT INTO `pengunjung` (`id_pengunjung`, `nama`, `email`, `telepon`, `tanggal_kunjungan`) VALUES
(2, 'Nizar Farizin', 'nizarishang@gmail.com', '082141001340', '2026-01-07 03:30:19'),
(3, 'Anggi Riantika', 'anggirriantika@gmail.com', '082097151162', '2026-01-07 03:31:18'),
(4, 'M. Raihan Alfarizi', 'rai.raihan2003@gmail.com', '0888991406684', '2026-01-07 03:40:32'),
(5, 'Raihan Alfarizi', 'rai.raihan2003@gmail.com', '0812564783924', '2026-01-11 08:54:52'),
(6, 'aDEL', 'Adeliyah90@gmail.com', '0811234567', '2026-01-20 02:43:16');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_denda`
--

CREATE TABLE `riwayat_denda` (
  `id_riwayat` int NOT NULL,
  `id_peminjaman` int NOT NULL,
  `jumlah_bayar` int NOT NULL,
  `tanggal_bayar` datetime DEFAULT CURRENT_TIMESTAMP,
  `sisa_denda` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `statistik_buku`
--

CREATE TABLE `statistik_buku` (
  `id_statistik` int NOT NULL,
  `id_buku` int NOT NULL,
  `total_dipinjam` int DEFAULT '0',
  `total_dikembalikan` int DEFAULT '0',
  `total_denda` decimal(10,2) DEFAULT '0.00',
  `last_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `statistik_buku`
--

INSERT INTO `statistik_buku` (`id_statistik`, `id_buku`, `total_dipinjam`, `total_dikembalikan`, `total_denda`, `last_updated`) VALUES
(2, 59, 1, 0, 0.00, '2026-01-05 08:03:01'),
(3, 70, 1, 0, 0.00, '2026-01-07 03:30:16'),
(4, 27, 1, 0, 0.00, '2026-01-07 03:36:46'),
(5, 105, 1, 0, 0.00, '2026-01-07 12:34:44'),
(6, 110, 1, 0, 0.00, '2026-01-11 09:44:01'),
(7, 113, 1, 0, 0.00, '2026-01-13 08:44:48'),
(8, 91, 1, 0, 0.00, '2026-01-20 02:45:13');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `iduser` int NOT NULL,
  `username` varchar(45) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`iduser`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`),
  ADD KEY `fk_kategori` (`id_kategori`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uuid` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `queue` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `nisn` (`nisn`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD KEY `fk_siswa_kelas` (`id_kelas`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`),
  ADD KEY `id_buku` (`id_buku`),
  ADD KEY `fk_peminjaman_siswa` (`id_siswa`);

--
-- Indexes for table `pengunjung`
--
ALTER TABLE `pengunjung`
  ADD PRIMARY KEY (`id_pengunjung`);

--
-- Indexes for table `riwayat_denda`
--
ALTER TABLE `riwayat_denda`
  ADD PRIMARY KEY (`id_riwayat`),
  ADD KEY `id_peminjaman` (`id_peminjaman`);

--
-- Indexes for table `statistik_buku`
--
ALTER TABLE `statistik_buku`
  ADD PRIMARY KEY (`id_statistik`),
  ADD KEY `id_buku` (`id_buku`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`iduser`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_peminjaman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pengunjung`
--
ALTER TABLE `pengunjung`
  MODIFY `id_pengunjung` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `riwayat_denda`
--
ALTER TABLE `riwayat_denda`
  MODIFY `id_riwayat` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `statistik_buku`
--
ALTER TABLE `statistik_buku`
  MODIFY `id_statistik` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `iduser` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `fk_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `fk_siswa_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_peminjaman_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_denda`
--
ALTER TABLE `riwayat_denda`
  ADD CONSTRAINT `riwayat_denda_ibfk_1` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`) ON DELETE CASCADE;

--
-- Constraints for table `statistik_buku`
--
ALTER TABLE `statistik_buku`
  ADD CONSTRAINT `statistik_buku_ibfk_1` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
