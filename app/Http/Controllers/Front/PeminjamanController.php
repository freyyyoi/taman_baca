<?php

namespace App\Http\Controllers\front;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Buku;
use App\Models\Peminjaman;

class PeminjamanController extends Controller
{
    public function index(Request $request)
    {
        $buku_id = intval($request->get('buku_id', 0));
        $buku = null;

        if ($buku_id > 0) {
            $buku = Buku::where('id_buku', $buku_id)->first();
        }

        $books = Buku::select('id_buku', 'judul', 'penulis', 'stok', 'cover')
            ->where('stok', '>', 0)
            ->orderBy('judul')
            ->get();

        return view('front.peminjaman', [
            'buku'  => $buku,
            'bukuList' => $books,
        ]);
    }


    public function store(Request $request)
    {
        $request->validate([
            'nama_user' => 'required|string|max:255',
            'no_telp' => 'required|digits_between:10,15',
            'alamat' => 'required|string',
            'jenis_kelamin' => 'required|in:Laki-laki,Perempuan',
            'buku_id' => 'required|exists:buku,id_buku',
            'tanggal_pinjam' => 'required|date',
            'batas_pengembalian' => 'nullable|date|after_or_equal:tanggal_pinjam',
        ]);

        $buku_id = intval($request->buku_id);

        $buku = Buku::where('id_buku', $buku_id)->first();

        if (!$buku || $buku->stok <= 0) {
            return back()->withErrors(['stok' => 'Stok buku tidak tersedia.'])->withInput();
        }

        DB::beginTransaction();

        try {
            Peminjaman::create([
                'nama_user' => $request->nama_user,
                'no_telp' => $request->no_telp,
                'alamat' => $request->alamat,
                'jenis_kelamin' => $request->jenis_kelamin,
                'id_buku' => $buku_id,
                'tanggal_pinjam' => $request->tanggal_pinjam,
                'batas_pengembalian' => $request->batas_pengembalian,
                'status' => 'Dipinjam',
            ]);

            $buku->decrement('stok');

            DB::commit();

            return redirect()
                ->route('home')
                ->with('success_modal', "Peminjaman buku '{$buku->judul}' berhasil! Silakan ambil buku di perpustakaan.");

        } catch (\Throwable $e) {
            DB::rollBack();
            dd($e->getMessage());
            return back()->withErrors(['error' => 'Terjadi kesalahan.'])->withInput();
        }
    }
}
