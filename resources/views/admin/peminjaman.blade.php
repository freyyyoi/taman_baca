@extends('layouts.admin')

@section('titleAdmin', 'Manajemen Peminjaman')

@push('adminStyle')
    <link rel="stylesheet" href="{{ asset('assets/css/dashboard.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/peminjamanAdmin.css') }}">
@endpush

@section('content')
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Manajemen Peminjaman</h1>
        <div class="text-muted small d-none d-md-block">
            <i class="fas fa-info-circle me-1"></i> Scroll horizontal untuk melihat semua kolom
        </div>
    </div>

    <!-- Notifications -->
    @if (session('success'))
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
            {{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    @if (session('error'))
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle me-2"></i>
            {{ session('error') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    <!-- Statistics Cards -->
    <div class="row g-4 mb-4">
        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $stat['total'] }}</div>
                        <div class="dashboard-stat-label">Total Peminjaman</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-exchange-alt dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $stat['dipinjam'] }}</div>
                        <div class="dashboard-stat-label">Sedang Dipinjam</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-book dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $stat['terlambat'] }}</div>
                        <div class="dashboard-stat-label">Terlambat</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-exclamation-triangle dashboard-stat-icon" style="color:#dc3545;"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">Rp {{ number_format($stat['total_denda'], 0, ',', '.') }}</div>
                        <div class="dashboard-stat-label">Total Denda Belum Dibayar</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-money-bill-wave dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Section -->
    <div class="card mb-4">
        <div class="card-body">
            <form method="GET" class="row g-3 align-items-center">
                <div class="col-md-6">
                    <label class="form-label">Filter Status:</label>
                    <select class="form-select" name="status" onchange="this.form.submit()">
                        <option value="">Semua Status</option>
                        <option value="Dipinjam" {{ $status_filter == 'Dipinjam' ? 'selected' : '' }}>Dipinjam</option>
                        <option value="Terlambat" {{ $status_filter == 'Terlambat' ? 'selected' : '' }}>Terlambat</option>
                        <option value="Dikembalikan" {{ $status_filter == 'Dikembalikan' ? 'selected' : '' }}>Dikembalikan
                        </option>
                    </select>
                </div>
                <div class="col-md-6 text-end">
                    <span class="text-muted">
                        Menampilkan {{ $data->count() }} data
                    </span>
                </div>
            </form>
        </div>
    </div>

    <!-- Tabel -->
    <div class="dashboard-table-card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <div><i class="fas fa-list me-2"></i> Daftar Peminjaman</div>
            <div class="text-muted small d-block d-md-none">
                <i class="fas fa-arrows-left-right"></i> Geser untuk melihat semua
            </div>
        </div>

        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Buku</th>
                            <th>Peminjam</th>
                            <th class="d-none d-md-table-cell">No Telp</th>
                            <th class="d-none d-md-table-cell">Jenis Kelamin</th>
                            <th class="d-none d-lg-table-cell">Alamat</th>
                            <th class="d-none d-md-table-cell">Jumlah</th>
                            <th>Pinjam</th>
                            <th>Batas</th>
                            <th class="d-none d-md-table-cell">Kembali</th>
                            <th>Status</th>
                            <th>Sisa Denda</th>
                            <th class="d-none d-md-table-cell">Total Denda</th>
                            <th>Sudah Bayar</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>

                    <tbody>
                        @forelse($data as $no => $p)
                            @php
                                $no++;
                                $sisa = $p->sisa_denda_terkini;
                                $total = $p->total_denda_terkini;
                                $bayar = $p->sudah_dibayar_display;
                                $hari = $p->hari_terlambat;
                            @endphp

                            <tr>
                                <td>{{ $no }}</td>

                                <!-- Buku + cover -->
                                <td>
                                    <div class="d-flex align-items-center">
                                        @if ($p->cover)
                                            <img src="{{ asset('assets/img/books/' . $p->cover) }}"
                                                style="width:35px;height:45px;object-fit:cover;border-radius:3px;border:1px solid #dee2e6;"
                                                class="me-2">
                                        @else
                                            <div style="width:35px;height:45px;border:1px solid #dee2e6;border-radius:3px;"
                                                class="me-2 d-flex align-items-center justify-content-center">
                                                <i class="fas fa-book text-muted"></i>
                                            </div>
                                        @endif

                                        <div>
                                            <div class="fw-bold small">{{ $p->judul }}</div>
                                            <small class="text-muted d-block"
                                                style="font-size:11px;">{{ $p->penulis }}</small>
                                        </div>
                                    </div>
                                </td>

                                <td>
                                    <div class="fw-bold small">{{ $p->nama_user }}</div>
                                </td>

                                <td class="d-none d-md-table-cell"><span class="small">{{ $p->no_telp }}</span></td>

                                <td class="d-none d-md-table-cell">
                                    @php
                                        $jk = strtolower(trim($p->jenis_kelamin));
                                    @endphp

                                    @if (in_array($jk, ['l', 'laki-laki', 'laki', 'pria']))
                                        <span class="badge bg-primary small">Laki</span>
                                    @elseif(in_array($jk, ['p', 'perempuan', 'wanita']))
                                        <span class="badge bg-pink small"
                                            style="background-color:#e83e8c;color:white;">Perempuan</span>
                                    @else
                                        <span class="badge bg-secondary small">{{ $p->jenis_kelamin }}</span>
                                    @endif
                                </td>

                                <td class="d-none d-lg-table-cell">
                                    <span class="small">
                                        {{ strlen($p->alamat) > 20 ? substr($p->alamat, 0, 20) . '...' : $p->alamat }}
                                    </span>
                                </td>

                                <td class="d-none d-md-table-cell">
                                    <span class="badge" style="background-color: #2c5aa0; color: #ffffff;">{{ $p->jumlah_pinjam }}</span>
                                </td>

                                <td><span class="small">{{ date('d/m/Y', strtotime($p->tanggal_pinjam)) }}</span></td>

                                <td>
                                    <span class="small">{{ date('d/m/Y', strtotime($p->batas_pengembalian)) }}</span>
                                    @if ($hari > 0)
                                        <br><small class="text-danger" style="font-size:11px;">+{{ $hari }}
                                            hari</small>
                                    @endif
                                </td>

                                <td class="d-none d-md-table-cell">
                                    @if ($p->tanggal_kembali)
                                        <span class="small">{{ date('d/m/Y', strtotime($p->tanggal_kembali)) }}</span>
                                    @else
                                        <span class="text-muted small">-</span>
                                    @endif
                                </td>

                                <!-- Status -->
                                <td>
                                    @if ($p->status_terlambat == 'Terlambat')
                                        <span class="badge badge-terlambat small"><i
                                                class="fas fa-exclamation-triangle me-1"></i> Terlambat</span>
                                    @elseif($p->status == 'Dipinjam')
                                        <span class="badge badge-dipinjam small">Dipinjam</span>
                                    @else
                                        <span class="badge badge-dikembalikan small">Dikembalikan</span>
                                    @endif
                                </td>

                                <!-- Sisa Denda -->
                                <td>
                                    @if ($sisa > 0)
                                        <span class="badge bg-danger small">Rp
                                            {{ number_format($sisa, 0, ',', '.') }}</span>
                                        @if ($hari > 0)
                                            <br><small class="text-muted" style="font-size:10px;">({{ $hari }}
                                                hari)</small>
                                        @endif
                                    @else
                                        <span class="badge bg-success small">Lunas</span>
                                    @endif
                                </td>

                                <td class="d-none d-md-table-cell">
                                    @if ($total > 0)
                                        <span class="badge bg-warning small">Rp
                                            {{ number_format($total, 0, ',', '.') }}</span>
                                    @else
                                        <span class="text-muted small">-</span>
                                    @endif
                                </td>

                                <td>
                                    @if ($bayar > 0)
                                        <span class="badge bg-success small">Rp
                                            {{ number_format($bayar, 0, ',', '.') }}</span>
                                    @else
                                        <span class="text-muted small">-</span>
                                    @endif
                                </td>

                                <td>
                                    <div class="btn-group btn-group-sm flex-nowrap">
                                        @if ($p->status == 'Dipinjam')
                                            <a href="{{ route('peminjaman.kembalikan', $p->id_peminjaman) }}"
                                                class="btn btn-success">
                                                <i class="fas fa-check"></i>
                                            </a>
                                        @endif

                                        @if ($sisa > 0)
                                            <button class="btn btn-warning"
                                                onclick="showBayarDenda({{ $p->id_peminjaman }}, {{ $sisa }})">
                                                <i class="fas fa-money-bill-wave"></i>
                                            </button>
                                        @endif

                                        <form action="{{ route('peminjaman.hapus', $p->id_peminjaman) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus data peminjaman ini?')">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-danger">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>

                                        <button class="btn btn-info" data-json="{{ json_encode($p) }}"
                                            onclick="showDetail(JSON.parse(this.getAttribute('data-json')))">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>

                        @empty
                            <tr>
                                <td colspan="15" class="text-center text-muted py-4">
                                    <i class="fas fa-exchange-alt fa-2x mb-3 d-block"></i>
                                    Belum ada data peminjaman
                                </td>
                            </tr>
                        @endforelse

                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal Detail -->
    <div class="modal fade" id="detailModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Detail Peminjaman</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body" id="detailContent">
                    <!-- JS akan inject kontennya di sini -->
                </div>

                <div class="modal-footer">
                    <button class="btn btn-secondary" data-bs-dismiss="modal">Tutup</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="bayarDendaModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">Bayar Denda - Cicilan</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <form method="POST" action="{{ route('peminjaman.bayar_denda', ':id') }}" id="bayarDendaForm">
                    @csrf
                    <div class="modal-body">
                        <input type="hidden" name="id" id="peminjaman_id">
                        <input type="hidden" id="sisaDendaAwal">

                        <div class="mb-3">
                            <label class="form-label">Sisa Denda Saat Ini:</label>
                            <input type="text" class="form-control" id="totalDenda" readonly>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Jumlah Bayar (Rp):</label>
                            <input type="number" class="form-control" name="jumlah" id="jumlahBayar" min="1"
                                required>
                            <small class="text-muted">
                                Bayar bisa dicicil. Setelah denda lunas, klik tombol centang (✓) untuk mengembalikan buku.
                            </small>
                            <div class="invalid-feedback">
                                Jumlah bayar tidak boleh melebihi sisa denda saat ini.
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Sisa Setelah Bayar:</label>
                            <input type="text" class="form-control" id="sisaDenda" readonly>
                        </div>

                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            Batal
                        </button>
                        <button type="submit" class="btn btn-primary">
                            Bayar Cicilan
                        </button>
                    </div>

                </form>

            </div>
        </div>
    </div>

    @if (session('confirm_pelunasan'))
        @php $data = session('confirm_pelunasan'); @endphp

        <div class="modal fade" id="confirmPelunasanModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-warning">
                        <h5 class="modal-title">
                            <i class="fas fa-exclamation-triangle me-2"></i>Konfirmasi Pelunasan Denda
                        </h5>
                    
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body">
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>
                            <strong>{{ $data['nama_user'] }}</strong> masih memiliki sisa denda.
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <strong>Total Denda:</strong><br>
                                <span class="text-warning fw-bold">
                                    Rp {{ number_format($data['total_denda'], 0, ',', '.') }}
                                </span>
                            </div>
                            <div class="col-md-6">
                                <strong>Sudah Dibayar:</strong><br>
                                <span class="text-success">
                                    Rp {{ number_format($data['sudah_dibayar'], 0, ',', '.') }}
                                </span>
                            </div>
                        </div>

                        <div class="alert alert-warning">
                            <i class="fas fa-money-bill-wave me-2"></i>
                            <strong>Sisa yang harus dibayar:</strong><br>
                            <span class="fs-4 fw-bold text-danger">
                                Rp {{ number_format($data['sisa_denda'], 0, ',', '.') }}
                            </span>

                            @if ($data['hari_terlambat'] > 0)
                                <br><small class="text-muted">(Terlambat {{ $data['hari_terlambat'] }} hari)</small>
                            @endif
                        </div>

                        <p class="mb-0">Apakah Anda ingin melunasi denda dan mengembalikan buku sekarang?</p>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times me-1"></i> Batal
                        </button>

                        <a href="{{ route('peminjaman.pelunasan_dan_kembalikan', $data['id']) }}"
                            class="btn btn-success">
                            <i class="fas fa-check me-1"></i> Ya, Lunasi & Kembalikan
                        </a>
                    </div>
                </div>
            </div>
        </div>
    @endif
@endsection

@push('adminScripts')
    <script src="{{ asset('js/peminjamanAdmin.js') }}"></script>
@endpush
