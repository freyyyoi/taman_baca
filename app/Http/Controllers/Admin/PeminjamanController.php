<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class PeminjamanController extends Controller
{
    private function updateDendaRealTime()
    {
        DB::table('peminjaman')
            ->where('status', 'Dipinjam')
            ->update([
                'total_denda' => DB::raw("
                    CASE 
                        WHEN status = 'Dipinjam' AND CURDATE() > batas_pengembalian
                        THEN DATEDIFF(CURDATE(), batas_pengembalian) * 2000
                        ELSE total_denda
                    END
                "),
                'total' => DB::raw("
                    CASE 
                        WHEN status = 'Dipinjam' AND CURDATE() > batas_pengembalian
                        THEN (DATEDIFF(CURDATE(), batas_pengembalian) * 2000) - COALESCE(sudah_dibayar,0)
                        ELSE total_denda - COALESCE(sudah_dibayar,0)
                    END
                ")
            ]);
    }

    public function index(Request $r)
    {
        $this->updateDendaRealTime();

        $status = $r->status ?? null;

        $query = DB::table('peminjaman as p')
            ->join('buku as b', 'p.id_buku', '=', 'b.id_buku')
            ->leftJoin('siswa as s', 'p.id_siswa', '=', 's.id_siswa')
            ->select(
                'p.*',
                'b.judul',
                'b.penulis',
                'b.cover',
                's.nama as nama_siswa',
                's.nisn',
                DB::raw("CASE WHEN p.status='Dipinjam' AND CURDATE()>p.batas_pengembalian
                    THEN DATEDIFF(CURDATE(),p.batas_pengembalian)*2000
                    ELSE p.total_denda END as total_denda_terkini"),
                DB::raw("CASE WHEN p.status='Dipinjam' AND CURDATE()>p.batas_pengembalian
                    THEN DATEDIFF(CURDATE(),p.batas_pengembalian) ELSE 0 END as hari_terlambat"),
                DB::raw("COALESCE(p.sudah_dibayar,0) as sudah_dibayar_display"),
                DB::raw("CASE 
                    WHEN p.status='Dipinjam' AND CURDATE()>p.batas_pengembalian THEN 'Terlambat'
                    WHEN p.status='Dipinjam' THEN 'Dipinjam'
                    ELSE 'Dikembalikan' END as status_terlambat"),
                DB::raw("COALESCE(p.total, 
                    GREATEST(0, 
                        (CASE WHEN p.status='Dipinjam' AND CURDATE()>p.batas_pengembalian 
                            THEN DATEDIFF(CURDATE(),p.batas_pengembalian)*2000 
                            ELSE p.total_denda END) - COALESCE(p.sudah_dibayar,0)
                    )
                ) as sisa_denda_terkini")
            );

        if ($status) {
            if ($status == 'Terlambat') {
                $query->where('p.status', 'Dipinjam')
                    ->whereRaw('CURDATE() > batas_pengembalian');
            } else {
                $query->where('p.status', $status);
            }
        }

        $data = $query->orderBy('p.tanggal_pinjam', 'DESC')->get();

        $stat = [
            'total'        => DB::table('peminjaman')->count(),
            'dipinjam'     => DB::table('peminjaman')->where('status', 'Dipinjam')->count(),
            'dikembalikan' => DB::table('peminjaman')->where('status', 'Dikembalikan')->count(),
            'terlambat'    => DB::table('peminjaman')
                ->where('status', 'Dipinjam')
                ->whereRaw('CURDATE() > batas_pengembalian')
                ->count(),
            'total_denda'  => DB::table('peminjaman')
                ->where('status', 'Dipinjam')
                ->select(DB::raw("
                    COALESCE(SUM(
                        CASE 
                            WHEN status='Dipinjam' AND CURDATE()>batas_pengembalian
                            THEN GREATEST(0,(DATEDIFF(CURDATE(),batas_pengembalian)*2000) - COALESCE(sudah_dibayar,0))
                            ELSE GREATEST(0,total_denda-COALESCE(sudah_dibayar,0))
                        END
                    ),0) AS total_denda
                "))->first()->total_denda
        ];

        return view('admin.peminjaman', [
            'data' => $data,
            'stat' => $stat,
            'status_filter' => $status,
        ]);
    }

    public function kembalikan($id)
    {
        $data = DB::table('peminjaman')->where('id_peminjaman', $id)->first();

        if (!$data) {
            return back()->with('error', 'Data tidak ditemukan');
        }

        $hariTelat = 0;
        $totalDenda = $data->total_denda;

        if (Carbon::now()->gt($data->batas_pengembalian)) {
            $hariTelat = Carbon::parse($data->batas_pengembalian)->diffInDays(now());
            $totalDenda = $hariTelat * 2000;
        }

        $sudahDibayar = $data->sudah_dibayar ?? 0;
        $sisaDenda = max(0, $totalDenda - $sudahDibayar);

        // --- TAMBAHAN: JIKA ADA DENDA, TRIGGER MODAL (STOP PROSES) ---
        if ($sisaDenda > 0) {
            $confirmData = [
                'id' => $data->id_peminjaman,
                'nama_user' => $data->nama_user ?? 'Peminjam', // Fallback jika kolom kosong
                'total_denda' => $totalDenda,
                'sudah_dibayar' => $sudahDibayar,
                'sisa_denda' => $sisaDenda,
                'hari_terlambat' => $hariTelat
            ];

            // Kirim session 'confirm_pelunasan' agar Blade memunculkan Modal
            return back()->with('confirm_pelunasan', $confirmData);
        }

        DB::table('peminjaman')
            ->where('id_peminjaman', $id)
            ->update([
                'status' => 'Dikembalikan',
                'tanggal_kembali' => now(),
                'total_denda' => $totalDenda,
                'total' => max(0, $totalDenda - ($data->sudah_dibayar ?? 0)),
            ]);

        return back()->with('success', 'Buku sudah dikembalikan');
    }

    public function bayarDenda(Request $r, $id)
    {
        $r->validate([
            'jumlah' => 'required|numeric|min:1'
        ]);

        $nominal = intval($r->jumlah); 

        $data = DB::table('peminjaman')->where('id_peminjaman', $id)->first();

        if (!$data) {
            return back()->with('error', 'Data peminjaman tidak ditemukan');
        }

        $sudah = $data->sudah_dibayar + $nominal;

        $sisaTagihan = max(0, $data->total_denda - $sudah);

        DB::table('peminjaman')->where('id_peminjaman', $id)->update([
            'sudah_dibayar' => $sudah,
            'total' => $sisaTagihan, 
        ]);

        return back()->with('success', 'Pembayaran denda sebesar Rp ' . number_format($nominal) . ' berhasil.');
    }

    public function pelunasanDanKembalikan($id)
    {
        $data = DB::table('peminjaman')->where('id_peminjaman', $id)->first();

        if (!$data) return back()->with('error', 'Data tidak ditemukan');

        // Hitung ulang denda fix saat ini
        $totalDendaFix = $data->total_denda;
        if (Carbon::now()->gt($data->batas_pengembalian)) {
             $hari = Carbon::parse($data->batas_pengembalian)->diffInDays(now());
             $totalDendaFix = $hari * 2000;
        }

        // Update jadi Lunas & Dikembalikan
        DB::table('peminjaman')->where('id_peminjaman', $id)->update([
            'status' => 'Dikembalikan',
            'tanggal_kembali' => now(),
            'total_denda' => $totalDendaFix,
            'sudah_dibayar' => $totalDendaFix, // Lunas
            'total' => 0
        ]);

        return back()->with('success', 'Denda dilunasi dan buku dikembalikan');
    }

    public function hapus($id)
    {
        DB::table('peminjaman')->where('id_peminjaman', $id)->delete();
        return back()->with('success', 'Data berhasil dihapus');
    }
}
