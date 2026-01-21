@extends('layouts.front')

@section('title', 'Peminjaman Buku')

@push('styles')
    <link rel="stylesheet" href="{{ asset('assets/css/peminjaman.css') }}">
    {{-- Tom Select for Searchable Dropdown --}}
    <link href="https://cdn.jsdelivr.net/npm/tom-select@2.3.1/dist/css/tom-select.bootstrap5.min.css" rel="stylesheet">
@endpush

@section('navbar') {{-- tes --}}
    {{-- kosong = navbar tidak ditampilkan --}}
@endsection

@section('content')
    <section class="page-header">
        <div class="container">
            <h1>Form Peminjaman Buku</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb justify-content-center">
                    <li class="breadcrumb-item"><a href="{{ route('home') }}">Beranda</a></li>
                    <li class="breadcrumb-item active">Form Peminjaman</li>
                </ol>
            </nav>
        </div>
    </section>

    <section class="container">
        <div class="form-section">
            <h2 class="section-title">Data Peminjaman</h2>

            @if (session('success'))
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    {!! session('success') !!}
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

            @if ($errors->any())
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>
                    <strong>Terjadi kesalahan:</strong>
                    <ul class="mb-0 mt-2">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            @endif

            <form method="POST" action="{{ route('peminjaman.store') }}">
                @csrf
                <div class="row g-4">
                    <div class="col-lg-6">
                        <h4 class="mb-4">
                            <i class="fas fa-user me-2"></i>Data Peminjam
                        </h4>

                        {{-- Mode Selector --}}
                        <div class="mb-4">
                            <label class="form-label required">Tipe Peminjam</label>
                            <div class="btn-group w-100" role="group">
                                <input type="radio" class="btn-check" name="tipe_peminjam" id="tipe_tamu" value="tamu" 
                                    {{ old('tipe_peminjam', 'tamu') == 'tamu' ? 'checked' : '' }}>
                                <label class="btn btn-outline-primary" for="tipe_tamu">
                                    <i class="fas fa-user-friends me-2"></i>Tamu
                                </label>

                                <input type="radio" class="btn-check" name="tipe_peminjam" id="tipe_siswa" value="siswa"
                                    {{ old('tipe_peminjam') == 'siswa' ? 'checked' : '' }}>
                                <label class="btn btn-outline-success" for="tipe_siswa">
                                    <i class="fas fa-user-graduate me-2"></i>Siswa
                                </label>
                            </div>
                        </div>

                        {{-- Form untuk Siswa --}}
                        <div id="form-siswa" style="display: {{ old('tipe_peminjam') == 'siswa' ? 'block' : 'none' }};">
                            <div class="mb-3">
                                <label class="form-label required">Pilih Siswa</label>
                                <select class="form-select" name="id_siswa" id="select_siswa">
                                    <option value="">-- Pilih Siswa --</option>
                                    @foreach($siswaList ?? [] as $siswa)
                                        <option value="{{ $siswa->id_siswa }}" 
                                            data-nama="{{ $siswa->nama }}"
                                            data-nisn="{{ $siswa->nisn }}"
                                            data-kelas="{{ optional($siswa->kelas)->nama_kelas ?? '-' }}"
                                            data-telp="{{ $siswa->no_telp ?? '-' }}"
                                            data-alamat="{{ $siswa->alamat ?? '-' }}"
                                            data-jk="{{ $siswa->jk }}"
                                            {{ old('id_siswa') == $siswa->id_siswa ? 'selected' : '' }}>
                                            {{ $siswa->nama }} - {{ $siswa->nisn }} ({{ optional($siswa->kelas)->nama_kelas ?? 'Tanpa Kelas' }})
                                        </option>
                                    @endforeach
                                </select>
                                <small class="text-muted">Pilih siswa yang terdaftar</small>
                            </div>

                            {{-- Info Siswa yang dipilih --}}
                            <div id="siswa-info" class="alert alert-info" style="display: none;">
                                <h6 class="alert-heading"><i class="fas fa-info-circle me-2"></i>Informasi Siswa</h6>
                                <div class="row">
                                    <div class="col-6">
                                        <small class="text-muted">Nama:</small>
                                        <div id="info-nama" class="fw-bold">-</div>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted">NISN:</small>
                                        <div id="info-nisn" class="fw-bold">-</div>
                                    </div>
                                    <div class="col-6 mt-2">
                                        <small class="text-muted">Kelas:</small>
                                        <div id="info-kelas" class="fw-bold">-</div>
                                    </div>
                                    <div class="col-6 mt-2">
                                        <small class="text-muted">Jenis Kelamin:</small>
                                        <div id="info-jk" class="fw-bold">-</div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        {{-- Form untuk Tamu --}}
                        <div id="form-tamu" style="display: {{ old('tipe_peminjam', 'tamu') == 'tamu' ? 'block' : 'none' }};">
                            <div class="mb-3">
                                <label class="form-label required">Nama Lengkap</label>
                                <input type="text" class="form-control" name="nama_user" id="input_nama"
                                    value="{{ old('nama_user') }}"
                                    placeholder="Masukkan nama lengkap">
                            </div>

                            <div class="mb-3">
                                <label class="form-label required">Nomor Telepon</label>
                                <input type="tel" class="form-control input-number" name="no_telp" id="input_telp"
                                    value="{{ old('no_telp') }}"
                                    placeholder="Contoh: 081234567890"
                                    pattern="[0-9]*" inputmode="numeric" minlength="10" maxlength="15"
                                    oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                                <small class="text-muted">Hanya angka, 10-15 digit</small>
                            </div>

                            <div class="mb-3">
                                <label class="form-label required">Alamat Lengkap</label>
                                <textarea class="form-control" name="alamat" id="input_alamat" rows="3"
                                    placeholder="Masukkan alamat lengkap">{{ old('alamat') }}</textarea>
                            </div>

                            <div class="mb-3">
                                <label class="form-label required">Jenis Kelamin</label>
                                <div>
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="jenis_kelamin"
                                            value="Laki-laki" id="laki"
                                            {{ old('jenis_kelamin') == 'Laki-laki' ? 'checked' : '' }}>
                                        <label class="form-check-label" for="laki">Laki-laki</label>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="jenis_kelamin"
                                            value="Perempuan" id="perempuan"
                                            {{ old('jenis_kelamin') == 'Perempuan' ? 'checked' : '' }}>
                                        <label class="form-check-label" for="perempuan">Perempuan</label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-6">
                        <h4 class="mb-4">
                            <i class="fas fa-book me-2"></i>Data Peminjaman
                        </h4>

                        <div class="mb-4">
                            <label class="form-label required">Pilih Buku</label>

                            @if ($buku)
                                <div class="book-selection-card">
                                    <div class="d-flex align-items-center">
                                        <div class="book-cover-preview">
                                            @if (!empty($buku->cover))
                                                <img src="{{ asset('assets/img/books/' . $buku->cover) }}"
                                                    alt="{{ $buku->judul }}"
                                                    onerror="this.style.display='none'">
                                                <div class="cover-placeholder" style="display: none;">
                                                    <i class="fas fa-book"></i>
                                                </div>
                                            @else
                                                <div class="cover-placeholder">
                                                    <i class="fas fa-book"></i>
                                                </div>
                                            @endif
                                        </div>
                                        <div class="book-info-preview">
                                            <div class="book-title-preview">{{ $buku->judul }}</div>
                                            <div class="book-author-preview">Oleh: {{ $buku->penulis }}</div>
                                            <small class="text-success">
                                                <i class="fas fa-check-circle me-1"></i>
                                                Stok tersedia: {{ $buku->stok }}
                                            </small>
                                        </div>
                                    </div>
                                    <input type="hidden" name="buku_id" id="selected_book_id" value="{{ $buku->id_buku }}">
                                </div>

                                <div class="mt-3">
                                    <button type="button" class="btn btn-outline-primary" id="gantiBukuBtn">
                                        <i class="fas fa-exchange-alt me-1"></i>Ganti Buku
                                    </button>

                                    <div class="book-dropdown mt-2" id="bookDropdown">
                                        <div class="dropdown-content">
                                            <div class="dropdown-header">
                                                <h6>Pilih Buku Lainnya</h6>
                                                <small class="text-muted">{{ count($bukuList) }} buku tersedia</small>
                                            </div>
                                            <div class="dropdown-list">
                                                @foreach ($bukuList as $buku_option)
                                                    @if ($buku_option->id_buku == $buku->id_buku) @continue @endif
                                                    
                                                    <div class="dropdown-item" 
                                                        data-book-id="{{ $buku_option->id_buku }}"
                                                        data-book-title="{{ $buku_option->judul }}"
                                                        data-book-author="{{ $buku_option->penulis }}"
                                                        data-book-stock="{{ $buku_option->stok }}"
                                                        data-book-cover="{{ $buku_option->cover }}">
                                                        <div class="book-option">
                                                            <div class="book-option-cover">
                                                                @if (!empty($buku_option->cover))
                                                                    <img src="{{ asset('assets/img/books/' . $buku_option->cover) }}"
                                                                        alt="{{ $buku_option->judul }}"
                                                                        onerror="this.style.display='none'">
                                                                    <div class="cover-placeholder" style="display: none;">
                                                                        <i class="fas fa-book"></i>
                                                                    </div>
                                                                @else
                                                                    <div class="cover-placeholder">
                                                                        <i class="fas fa-book"></i>
                                                                    </div>
                                                                @endif
                                                            </div>
                                                            <div class="book-option-info">
                                                                <div class="book-option-title">{{ $buku_option->judul }}</div>
                                                                <div class="book-option-author">{{ $buku_option->penulis }}</div>
                                                                <div class="book-option-meta">
                                                                    <span class="text-success">
                                                                        <i class="fas fa-check-circle me-1"></i>
                                                                        Stok: {{ $buku_option->stok }}
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                @endforeach
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            @else
                                <select class="form-select" name="buku_id" required>
                                    <option value="">Pilih Buku</option>
                                    @foreach ($bukuList as $buku_option)
                                        <option value="{{ $buku_option->id_buku }}"
                                            {{ old('buku_id') == $buku_option->id_buku ? 'selected' : '' }}>
                                            {{ $buku_option->judul }} - {{ $buku_option->penulis }} 
                                            (Stok: {{ $buku_option->stok }})
                                        </option>
                                    @endforeach
                                </select>
                                <div class="mt-2">
                                    <a href="{{ route('koleksi') }}" class="btn btn-sm btn-outline-primary">
                                        <i class="fas fa-search me-1"></i>Cari Buku Lainnya
                                    </a>
                                </div>
                            @endif
                        </div>

                        <div class="mb-3">
                            <label class="form-label required">Tanggal Pinjam</label>
                            <input type="date" class="form-control" name="tanggal_pinjam"
                                value="{{ old('tanggal_pinjam', date('Y-m-d')) }}"
                                min="{{ date('Y-m-d') }}" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label required">Batas Pengembalian</label>
                            <input type="date" class="form-control" name="batas_pengembalian"
                                value="{{ old('batas_pengembalian', date('Y-m-d', strtotime('+7 days'))) }}"
                                min="{{ date('Y-m-d', strtotime('+1 day')) }}" required>
                            <small class="text-muted">Maksimal peminjaman 7 hari</small>
                        </div>

                        <div class="alert alert-info">
                            <h6 class="alert-heading"><i class="fas fa-info-circle me-2"></i>Ketentuan Peminjaman</h6>
                            <ul class="mb-0">
                                <li>Masa peminjaman maksimal 7 hari</li>
                                <li>Denda keterlambatan Rp 2.000 per hari</li>
                                <li>Buku harus dikembalikan dalam kondisi baik</li>
                                <li>Show receipt ketika mengambil buku</li>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class="row mt-4">
                    <div class="col-12 text-center">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="fas fa-paper-plane me-2"></i>Ajukan Peminjaman
                        </button>
                        <a href="{{ route('home') }}" class="btn btn-outline-secondary btn-lg ms-2">
                            <i class="fas fa-arrow-left me-2"></i>Kembali
                        </a>
                    </div>
                </div>
            </form>
        </div>
    </section>
@endsection

@push('scripts')
<script src="https://cdn.jsdelivr.net/npm/tom-select@2.3.1/dist/js/tom-select.complete.min.js"></script>
<script src="{{ asset('js/peminjaman.js') }}"></script>
@endpush
