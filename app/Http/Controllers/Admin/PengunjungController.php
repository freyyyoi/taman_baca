<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Pengunjung;

class PengunjungController extends Controller
{
    public function index()
    {
        $pengunjung = Pengunjung::orderBy('tanggal_kunjungan', 'desc')->get();

        return view('admin.pengunjung', compact('pengunjung'));
    }

    public function destroy($id)
    {
        $data = Pengunjung::where('id_pengunjung', $id)->first();

        if ($data) {
            $data->delete();
            return back()->with('success', 'Data pengunjung berhasil dihapus!');
        }

        return back()->with('error', 'Gagal menghapus data pengunjung!');
    }
}
