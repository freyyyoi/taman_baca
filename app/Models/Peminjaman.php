<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Peminjaman extends Model
{
    protected $table = "peminjaman";
    protected $primaryKey = 'id_peminjaman'; 
    public $timestamps = false;
    protected $fillable = [
        'nama_user',
        'no_telp',
        'alamat',
        'jenis_kelamin',
        'id_siswa',
        'id_buku',
        'tanggal_pinjam',
        'batas_pengembalian',
        'status',
    ];

    public function buku()
    {
        return $this->belongsTo(Buku::class, 'id_buku', 'id_buku');
    }

    public function siswa()
    {
        return $this->belongsTo(Siswa::class, 'id_siswa', 'id_siswa');
    }
}
