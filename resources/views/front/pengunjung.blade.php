@extends('layouts.front')

@section('title', 'Form Pengunjung')

@push('styles')
<link rel="stylesheet" href="{{ asset('assets/css/pengunjung.css') }}">
@endpush

@section('content')

<section class="page-header">
    <div class="container">
        <h1>Form Pengunjung</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="{{ route('home') }}">Beranda</a></li>
                <li class="breadcrumb-item active">Form Pengunjung</li>
            </ol>
        </nav>
    </div>
</section>

<section class="container my-5">
    <div class="form-section">
        <div class="row">
            <div class="col-lg-8">

                <div class="form-icon">
                    <i class="fas fa-user-plus"></i>
                </div>

                @if(session('success'))
                    <div class="alert alert-success alert-dismissible fade show">
                        <i class="fas fa-check-circle me-2"></i>
                        <strong>Terima kasih!</strong> {{ session('success') }}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                @endif

                @if($errors->any())
                    <div class="alert alert-danger alert-dismissible fade show">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        <strong>Terjadi kesalahan:</strong>
                        <ul class="mb-0 mt-2">
                            @foreach($errors->all() as $err)
                                <li>{{ $err }}</li>
                            @endforeach
                        </ul>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                @endif

                <h2 class="text-center mb-4">Form Data Pengunjung</h2>
                <p class="text-center text-muted mb-5">
                    Silakan isi form berikut untuk mendata kunjungan Anda.
                </p>

                <form method="POST" action="{{ route('pengunjung.store') }}">
                    @csrf

                    <div class="row g-4">
                        <div class="col-12">
                            <label class="form-label">Nama Lengkap <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="nama"
                                value="{{ old('nama') }}" required placeholder="Masukkan nama lengkap Anda">
                        </div>

                        <div class="col-12">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" name="email"
                                value="{{ old('email') }}" placeholder="email@contoh.com">
                        </div>

                        <div class="col-12">
                            <label class="form-label">Nomor Telepon/HP <span class="text-danger">*</span></label>
                            <input type="tel" class="form-control" name="telepon"
                                value="{{ old('telepon') }}" required placeholder="08xxxxxxxxxx">
                        </div>

                        <div class="col-12">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" name="setuju" value="1"
                                    {{ old('setuju') ? 'checked' : '' }} required>
                                <label class="form-check-label">
                                    Saya menyetujui pengumpulan data ini untuk administrasi perpustakaan
                                </label>
                            </div>
                        </div>

                        <div class="col-12 text-center">
                            <button type="submit" class="btn btn-primary btn-lg px-5">
                                <i class="fas fa-paper-plane me-2"></i>Kirim Form
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <div class="col-lg-4">
                <div class="contact-info">

                    <h4 class="mb-4">Informasi Kontak</h4>

                    <div class="contact-item">
                        <div class="contact-icon"><i class="fas fa-map-marker-alt"></i></div>
                        <div class="contact-text">
                            <h5>Alamat</h5>
                            <p>Jl. Perpustakaan No. 123<br>Jakarta Selatan, 12550</p>
                        </div>
                    </div>

                    <div class="contact-item">
                        <div class="contact-icon"><i class="fas fa-phone"></i></div>
                        <div class="contact-text">
                            <h5>Telepon</h5>
                            <p>(021) 1234-5678</p>
                        </div>
                    </div>

                    <div class="contact-item">
                        <div class="contact-icon"><i class="fas fa-envelope"></i></div>
                        <div class="contact-text">
                            <h5>Email</h5>
                            <p>info@tbm-library.ac.id</p>
                        </div>
                    </div>

                    <div class="contact-item">
                        <div class="contact-icon"><i class="fas fa-clock"></i></div>
                        <div class="contact-text">
                            <h5>Jam Operasional</h5>
                            <p>Senin - Jumat: 08.00 - 16.00<br>Sabtu - Minggu: Tutup</p>
                        </div>
                    </div>

                    <div class="mt-4">
                        <h6>Mengapa mengisi form ini?</h6>
                        <ul class="list-unstyled text-muted small">
                            <li><i class="fas fa-check text-success me-2"></i>Data untuk statistik pengunjung</li>
                            <li><i class="fas fa-check text-success me-2"></i>Perbaikan layanan perpustakaan</li>
                            <li><i class="fas fa-check text-success me-2"></i>Informasi program terbaru</li>
                        </ul>
                    </div>

                </div>
            </div>

        </div>
    </div>
</section>

@endsection
