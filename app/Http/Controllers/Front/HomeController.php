<?php

namespace App\Http\Controllers\front;

use App\Http\Controllers\Controller;
use App\Models\Buku;
use App\Models\Kategori;
use App\Models\Peminjaman;
use Illuminate\Support\Facades\DB;

class HomeController extends Controller
{
    public function index()
    {
        $total_buku = DB::table('buku')->count();

        $total_pengunjung = DB::table('pengunjung')->count();

        $total_dipinjam = DB::table('peminjaman')
            ->where('status', '!=', 'Dikembalikan')
            ->count();

        $buku_baru = Buku::orderBy('created_at', 'DESC')
            ->limit(4)
            ->get();

        $buku_populer = Buku::select('buku.*', 'kategori.nama_kategori')
            ->leftJoin('peminjaman', 'peminjaman.id_buku', '=', 'buku.id_buku')
            ->leftJoin('kategori', 'kategori.id_kategori', '=', 'buku.id_kategori')
            ->whereIn('peminjaman.status', ['Dipinjam', 'Dikembalikan'])
            ->groupBy('buku.id_buku', 'kategori.nama_kategori')
            ->orderByRaw('COUNT(peminjaman.id_peminjaman) DESC')
            ->orderBy('buku.judul', 'ASC')
            ->selectRaw('COUNT(peminjaman.id_peminjaman) as total_pinjam')
            ->limit(4)
            ->get();


        if ($buku_populer->count() == 0) {
            $buku_populer = Buku::select('buku.*', 'kategori.nama_kategori')
                ->leftJoin('kategori', 'kategori.id_kategori', '=', 'buku.id_kategori')
                ->orderBy('buku.stok', 'DESC')
                ->orderBy('buku.created_at', 'DESC')
                ->selectRaw('buku.stok as total_pinjam')
                ->limit(4)
                ->get();
        }

        return view('front.home', [
            'stats' => [
                'total_buku'      => $total_buku,
                'total_pengunjung'=> $total_pengunjung,
                'total_dipinjam'  => $total_dipinjam,
            ],
            'bukuBaru'    => $buku_baru,
            'bukuPopuler' => $buku_populer,
        ]);
    }
}
