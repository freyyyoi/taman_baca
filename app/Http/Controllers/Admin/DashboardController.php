<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function index()
    {
        if (!session()->has('admin')) {
            return redirect('/login');
        }

        $totalBuku = DB::table('buku')->count();

        $totalPeminjaman = DB::table('peminjaman')
            ->where('status', 'Dipinjam')
            ->count();

        $pengunjungHariIni = DB::table('pengunjung')
            ->whereDate('tanggal_kunjungan', now())
            ->count();

        $bukuTersedia = DB::table('buku')
            ->where('stok', '>', 0)
            ->count();

        $bukuTidakTersedia = DB::table('buku')
            ->where('stok', '=', 0)
            ->count();

        if ($totalBuku > 0) {
            $ketersediaan = round(($bukuTersedia / $totalBuku) * 100);
            $ketersediaan = max(0, min(100, $ketersediaan));
        } else {
            $ketersediaan = 0;
        }

        $bukuPopuler = DB::table('buku as b')
            ->select(
                'b.id_buku',
                'b.judul',
                DB::raw("(SELECT COUNT(*) 
                            FROM peminjaman p 
                            WHERE p.id_buku = b.id_buku 
                            AND p.status IN ('Dipinjam', 'Dikembalikan')
                        ) as total_pinjam")
            )
            ->orderByDesc('total_pinjam')
            ->orderBy('judul')
            ->limit(5)
            ->get();

        return view('admin.dashboard', [
            'totalBuku'         => $totalBuku,
            'totalPeminjaman'   => $totalPeminjaman,
            'pengunjungHariIni' => $pengunjungHariIni,
            'bukuTersedia'      => $bukuTersedia,
            'bukuTidakTersedia' => $bukuTidakTersedia,
            'ketersediaan'      => $ketersediaan,
            'bukuPopuler'       => $bukuPopuler
        ]);
    }
}
