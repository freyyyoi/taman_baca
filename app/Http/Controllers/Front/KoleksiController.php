<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Buku;
use App\Models\Kategori;

class KoleksiController extends Controller
{
    public function index(Request $request)
    {
        $search = $request->input('search');
        $kategori_filter = $request->input('kategori');

        $books = Buku::query()
            ->select('buku.*', 'kategori.nama_kategori')
            ->leftJoin('kategori', 'kategori.id_kategori', '=', 'buku.id_kategori')
            ->when($search, function ($q) use ($search) {
                $q->where(function ($sub) use ($search) {
                    $sub->where('buku.judul', 'like', "%{$search}%")
                        ->orWhere('buku.penulis', 'like', "%{$search}%")
                        ->orWhere('buku.penerbit', 'like', "%{$search}%")
                        ->orWhere('kategori.nama_kategori', 'like', "%{$search}%");
                });
            })
            ->when($kategori_filter, function ($q) use ($kategori_filter) {
                $q->where('buku.id_kategori', $kategori_filter);
            })
            ->orderBy('buku.created_at', 'DESC')
            ->paginate(12); 

        $total_buku = $books->total(); 

        $categories = Kategori::orderBy('nama_kategori')->get();

        return view('front.koleksi', [
            'data' => [
                'books'      => $books,
                'total_buku' => $total_buku,
            ],
            'filters' => [
                'search'   => $search,
                'kategori' => $kategori_filter,
            ],
            'categories' => $categories,
        ]);
    }
}