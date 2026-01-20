<?php

namespace App\Http\Controllers\front;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Pengunjung;

class PengunjungController extends Controller
{
    public function index(Request $request){
        return view('front.pengunjung');
    }

    public function store(Request $request){
        $request->validate([
            'nama' => 'required|string|max:255',
            'email' => 'nullable|email|max:255',
            'telepon' => 'required|digits_between:10,15',
            'setuju' => 'accepted',
        ],[
            'nama.required' => 'Nama lengkap harus diisi',
            'telepon.required' => 'Nomor telepon harus diisi',
            'telepon.digits_between' => 'Nomor telepon harus 10-15 digit',
            'setuju.accepted' => 'Anda harus menyetujui pengumpulan data',
        ]);

        Pengunjung::create([
            'nama' => $request->nama,
            'email' => $request->email,
            'telepon' => $request->telepon,
            'tanggal_kunjungan' => now(),
        ]);

        return redirect()
            ->route('pengunjung.index')
            ->with('success', 'Terima kasih! Data pengunjung berhasil disimpan.');
    }
}
