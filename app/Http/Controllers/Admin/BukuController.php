<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BukuController extends Controller
{
    public function index(Request $request)
    {
        if (!session()->has('admin')) {
            return redirect('/login');
        }

        $kategori = DB::table('kategori')
            ->orderBy('nama_kategori')
            ->get();

        $buku = DB::table('buku as b')
            ->leftJoin('kategori as k', 'b.id_kategori', '=', 'k.id_kategori')
            ->select('b.*', 'k.nama_kategori as kategori')
            ->orderBy('b.id_buku', 'DESC')
            ->get();

        return view('admin.buku', [
            'kategori' => $kategori,
            'buku'     => $buku
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'judul'           => 'required|string',
            'penulis'         => 'nullable|string',
            'penerbit'        => 'nullable|string',
            'tahun_terbit'    => 'nullable|string',
            'isbn'            => 'nullable|string',
            'stok'            => 'required|integer|min:0',
            'jumlah_halaman'  => 'nullable|integer',
            'resume'          => 'nullable|string',
            'id_kategori'     => 'nullable|integer',
            'cover'           => 'nullable|image|max:2048'
        ]);

        if (DB::table('buku')->where('judul', $request->judul)->exists()) {
            return back()->with('error', "Buku dengan judul '{$request->judul}' sudah ada!");
        }

        $cover = null;

        if ($request->hasFile('cover')) {
            $file = $request->file('cover');
            $cover = time() . '_' . $file->getClientOriginalName();
            $file->move(public_path('assets/img/books'), $cover);
        }

        DB::table('buku')->insert([
            'cover'       => $cover,
            'judul'          => $request->judul,
            'resume'         => $request->resume,
            'jumlah_halaman' => $request->jumlah_halaman,
            'penulis'        => $request->penulis,
            'isbn'           => $request->isbn,
            'tahun_terbit'   => $request->tahun_terbit,
            'penerbit'       => $request->penerbit,
            'id_kategori'    => $request->id_kategori,
            'stok'           => $request->stok,
        ]);

        return redirect()->route('admin.buku')
            ->with('success', 'Buku berhasil ditambahkan!');
    }

    public function edit($id)
    {
        if (!session()->has('admin')) {
            return redirect('/login');
        }

        $buku = DB::table('buku')->where('id_buku', $id)->first();

        $kategori = DB::table('kategori')
            ->orderBy('nama_kategori')
            ->get();

        return view('admin.buku.edit', compact('buku', 'kategori'));
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'judul'           => 'required|string',
            'penulis'         => 'nullable|string',
            'penerbit'        => 'nullable|string',
            'tahun_terbit'    => 'nullable|string',
            'isbn'            => 'nullable|string',
            'stok'            => 'required|integer|min:0',
            'jumlah_halaman'  => 'nullable|integer',
            'resume'          => 'nullable|string',
            'id_kategori'     => 'nullable|integer',
            'cover'        => 'nullable|image|max:2048'
        ]);

        $oldcover = DB::table('buku')
            ->where('id_buku', $id)
            ->value('cover');

        $cover = $oldcover;

        if ($request->hasFile('cover')) {

            $oldPath = public_path('assets/img/books/' . $oldcover);
            if ($oldcover && file_exists($oldPath)) {
                unlink($oldPath);
            }

            $file = $request->file('cover');
            $cover = time().'_'.$file->getClientOriginalName();
            $file->move(public_path('assets/img/books'), $cover);
        }

        DB::table('buku')->where('id_buku', $id)->update([
            'cover'       => $cover,
            'judul'          => $request->judul,
            'resume'         => $request->resume,
            'jumlah_halaman' => $request->jumlah_halaman,
            'penulis'        => $request->penulis,
            'isbn'           => $request->isbn,
            'tahun_terbit'   => $request->tahun_terbit,
            'penerbit'       => $request->penerbit,
            'id_kategori'    => $request->id_kategori,
            'stok'           => $request->stok,
        ]);

        return redirect()->route('admin.buku')
            ->with('success', 'Buku berhasil diperbarui!');
    }

    public function destroy($id)
    {
        $cover = DB::table('buku')->where('id_buku', $id)->value('cover');

        if ($cover) {
            $path = public_path('assets/img/books/' . $cover);
            if (file_exists($path)) {
                unlink($path);
            }
        }

        DB::table('buku')->where('id_buku', $id)->delete();

        return redirect()->route('admin.buku')
            ->with('success', 'Buku berhasil dihapus!');
    }
}
