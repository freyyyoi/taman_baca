@extends('layouts.admin')

@section('titleAdmin', 'Dashboard Admin')

@push('adminStyle')
<link rel="stylesheet" href="{{ asset('assets/css/dashboard.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/dashboard2.css') }}">
@endpush

@section('content')
    <div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Dashboard</h1>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $totalBuku }}</div>
                        <div class="dashboard-stat-label">Total Buku</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-book dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>

        {{-- SEDANG DIPINJAM --}}
        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $totalPeminjaman }}</div>
                        <div class="dashboard-stat-label">Sedang Dipinjam</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-exchange-alt dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>

        {{-- PENGUNJUNG HARI INI --}}
        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">
                        <div class="dashboard-stat-number">{{ $pengunjungHariIni }}</div>
                        <div class="dashboard-stat-label">Pengunjung Hari Ini</div>
                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-users dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>

        {{-- KETERSEDIAAN BUKU --}}
        <div class="col-xl-3 col-md-6">
            <div class="dashboard-stat-card">
                <div class="row align-items-center">
                    <div class="col-8">

                        @php
                            $availability_class =
                                $ketersediaan >= 70
                                    ? 'availability-high'
                                    : ($ketersediaan >= 30
                                        ? 'availability-medium'
                                        : 'availability-low');
                        @endphp

                        <div class="dashboard-stat-number {{ $availability_class }}">
                            {{ $ketersediaan }}%
                        </div>

                        <div class="dashboard-stat-label">Ketersediaan Buku</div>
                        <small class="text-muted">
                            {{ $bukuTersedia }} dari {{ $totalBuku }} buku tersedia
                        </small>

                    </div>
                    <div class="col-4 text-end">
                        <i class="fas fa-chart-line dashboard-stat-icon"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    {{-- TABLES --}}
    <div class="row g-4">
        <div class="col-lg-6">
            <div class="dashboard-table-card">
                <div class="card-header">
                    <i class="fas fa-fire me-2"></i> Buku Terpopuler
                </div>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Judul Buku</th>
                                    <th>Total Dipinjam</th>
                                </tr>
                            </thead>

                            <tbody>
                                @if ($bukuPopuler->count() > 0)
                                    @foreach ($bukuPopuler as $buku)
                                        <tr>
                                            <td class="fw-bold">{{ $buku->judul }}</td>
                                            <td>
                                                <span class="badge bg-primary">
                                                    {{ $buku->total_pinjam }} kali
                                                </span>
                                            </td>
                                        </tr>
                                    @endforeach
                                @else
                                    <tr>
                                        <td colspan="2" class="text-center text-muted py-4">
                                            <i class="fas fa-book fa-2x mb-3 d-block"></i>
                                            Belum ada data peminjaman
                                        </td>
                                    </tr>
                                @endif
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        {{-- QUICK ACTIONS --}}
        <div class="col-lg-6">
            <div class="dashboard-table-card">
                <div class="card-header">
                    <i class="fas fa-bolt me-2"></i> Quick Actions
                </div>

                <div class="card-body">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <a href="{{ route('admin.buku') }}" class="btn btn-primary quick-action-btn">
                                <i class="fas fa-book fa-2x mb-2"></i><br>
                                <strong>Kelola Buku</strong>
                            </a>
                        </div>

                        <div class="col-md-6">
                            <a href="{{ route('admin.peminjaman') }}" class="btn btn-success quick-action-btn">
                                <i class="fas fa-hand-holding fa-2x mb-2"></i><br>
                                <strong>Peminjaman</strong>
                            </a>
                        </div>

                        <div class="col-md-6">
                            <a href="{{ route('admin.pengunjung') }}" class="btn btn-info quick-action-btn">
                                <i class="fas fa-users fa-2x mb-2"></i><br>
                                <strong>Data Pengunjung</strong>
                            </a>
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </div>
@endsection

@push('adminScripts')
    <script src="{{ asset('js/admin.js')  }}"></script>
@endpush