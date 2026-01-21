<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\front\HomeController;
use App\Http\Controllers\front\KoleksiController;
use App\Http\Controllers\front\PeminjamanController;
use App\Http\Controllers\front\PengunjungController;
use App\Http\Controllers\LoginController;

use App\Http\Controllers\admin\DashboardController;
use App\Http\Controllers\admin\BukuController;
use App\Http\Controllers\admin\PeminjamanController as PeminjamanControllerAdmin;
use App\Http\Controllers\admin\PengunjungController as PengunjungControllerAdmin;

Route::get('/', [HomeController::class, 'index'])->name('home');
Route::get('/koleksi', [KoleksiController::class, 'index'])->name('koleksi');
Route::get('/peminjaman', [PeminjamanController::class, 'index'])->name('peminjaman.index');
Route::get('/pengunjung', [PengunjungController::class, 'index'])->name('pengunjung.index');
Route::get('/login', [LoginController::class, 'index'])->name('login');
Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

Route::post('/peminjaman', [PeminjamanController::class, 'store'])->name('peminjaman.store');
Route::post('/pengunjung', [PengunjungController::class, 'store'])->name('pengunjung.store');
Route::post('/login', [LoginController::class, 'authenticate'])->name('login.post');

Route::middleware(['admin'])->group(function () {
    Route::get('/admin', [DashboardController::class, 'index'])->name('dashboard');

    Route::get('/admin/buku', [BukuController::class, 'index'])->name('admin.buku');
    Route::post('/admin/buku',       [BukuController::class, 'store'])->name('buku.store');
    Route::put('/admin/buku/{id}',   [BukuController::class, 'update'])->name('buku.update');
    Route::delete('/admin/buku/{id}',[BukuController::class, 'destroy'])->name('buku.delete');  

    Route::get('/admin/peminjaman', [PeminjamanControllerAdmin::class, 'index'])->name('admin.peminjaman');
    Route::get('/admin/peminjaman/kembalikan/{id}', [PeminjamanControllerAdmin::class, 'kembalikan'])->name('peminjaman.kembalikan');
    Route::get('/admin/peminjaman/pelunasan-dan-kembalikan/{id}', [PeminjamanControllerAdmin::class, 'pelunasanDanKembalikan'])->name('peminjaman.pelunasan_dan_kembalikan');
    Route::post('/admin/peminjaman/bayar-denda/{id}', [PeminjamanControllerAdmin::class, 'bayarDenda'])->name('peminjaman.bayar_denda');
    Route::delete('/admin/peminjaman/hapus/{id}', [PeminjamanControllerAdmin::class, 'hapus'])->name('peminjaman.hapus');

    Route::get('/admin/pengunjung', [PengunjungControllerAdmin::class, 'index'])->name('admin.pengunjung');
    Route::delete('/admin/pengunjung/{id}', [PengunjungControllerAdmin::class, 'destroy'])->name('pengunjung.delete');

    // Manajemen Siswa
    Route::get('/admin/siswa', [\App\Http\Controllers\admin\SiswaController::class, 'index'])->name('admin.siswa');
    Route::post('/admin/siswa', [\App\Http\Controllers\admin\SiswaController::class, 'store'])->name('siswa.store');
    Route::put('/admin/siswa/{id}', [\App\Http\Controllers\admin\SiswaController::class, 'update'])->name('siswa.update');
    Route::delete('/admin/siswa/{id}', [\App\Http\Controllers\admin\SiswaController::class, 'destroy'])->name('siswa.delete');
    Route::post('/admin/siswa/import', [\App\Http\Controllers\admin\SiswaController::class, 'import'])->name('siswa.import');
    Route::get('/admin/siswa/download-template', [\App\Http\Controllers\admin\SiswaController::class, 'downloadTemplate'])->name('siswa.download_template');
});