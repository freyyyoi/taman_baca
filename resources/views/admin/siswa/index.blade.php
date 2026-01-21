@extends('layouts.admin')

@section('titleAdmin', 'Manajemen Siswa')

@push('adminStyle')
    <link rel="stylesheet" href="{{ asset('assets/css/dashboard.css') }}">
    <style>
        .form-label.required::after {
            content: " *";
            color: red;
        }
    </style>
@endpush

@section('content')
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h1 class="h2">Manajemen Siswa</h1>
        <div class="btn-toolbar mb-2 mb-md-0">
            <button type="button" class="btn btn-sm btn-outline-primary me-2" data-bs-toggle="modal" data-bs-target="#importModal">
                <i class="fas fa-file-import me-1"></i> Import Siswa
            </button>
            <button type="button" class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="fas fa-plus me-1"></i> Tambah Siswa
            </button>
        </div>
    </div>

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

    <div class="card shadow-sm">
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Nama</th>
                            <th>NISN</th>
                            <th>L/P</th>
                            <th>Kelas</th>
                            <th>Tgl Masuk</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($data as $no => $s)
                        <tr>
                            <td>{{ $loop->iteration }}</td>
                            <td><span class="fw-bold">{{ $s->nama }}</span></td>
                            <td><code>{{ $s->nisn ?? '-' }}</code></td>
                            <td>
                                @if($s->jk == 'Laki-laki')
                                    <span class="badge bg-primary">L</span>
                                @else
                                    <span class="badge bg-pink" style="background-color: #e83e8c; color: white;">P</span>
                                @endif
                            </td>
                            <td>{{ $s->kelas->nama_kelas ?? '-' }}</td>
                            <td>{{ $s->tgl_masuk ? date('d/m/Y', strtotime($s->tgl_masuk)) : '-' }}</td>
                            <td class="text-center">
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#editModal{{ $s->id_siswa }}">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <form action="{{ route('siswa.delete', $s->id_siswa) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus data siswa ini?')">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-danger">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>

                        <!-- Modal Edit -->
                        <div class="modal fade" id="editModal{{ $s->id_siswa }}" tabindex="-1">
                            <div class="modal-dialog modal-lg">
                                <form action="{{ route('siswa.update', $s->id_siswa) }}" method="POST" class="modal-content">
                                    @csrf
                                    @method('PUT')
                                    <div class="modal-header">
                                        <h5 class="modal-title">Edit Siswa: {{ $s->nama }}</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body overflow-auto" style="max-height: 70vh;">
                                        <div class="row g-3">
                                            <div class="col-md-6">
                                                <label class="form-label required">Nama Lengkap</label>
                                                <input type="text" class="form-control" name="nama" value="{{ $s->nama }}" required>
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">NIPD</label>
                                                <input type="text" class="form-control" name="nipd" value="{{ $s->nipd }}">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label required">Jenis Kelamin</label>
                                                <select class="form-select" name="jk" required>
                                                    <option value="Laki-laki" {{ $s->jk == 'Laki-laki' ? 'selected' : '' }}>Laki-laki</option>
                                                    <option value="Perempuan" {{ $s->jk == 'Perempuan' ? 'selected' : '' }}>Perempuan</option>
                                                </select>
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">NISN</label>
                                                <input type="text" class="form-control" name="nisn" value="{{ $s->nisn }}">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">NIK</label>
                                                <input type="text" class="form-control" name="nik" value="{{ $s->nik }}">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">Tempat Lahir</label>
                                                <input type="text" class="form-control" name="tempat_lahir" value="{{ $s->tempat_lahir }}">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">Tanggal Lahir</label>
                                                <input type="date" class="form-control" name="tanggal_lahir" value="{{ $s->tanggal_lahir }}">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Agama</label>
                                                <input type="text" class="form-control" name="agama" value="{{ $s->agama }}">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Tingkatan</label>
                                                <input type="text" class="form-control" name="tingkatan" value="{{ $s->tingkatan }}" placeholder="SD/SMP/SMA">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">Kelas</label>
                                                <select class="form-select" name="id_kelas">
                                                    <option value="">-- Pilih Kelas --</option>
                                                    @foreach($kelasList as $k)
                                                        <option value="{{ $k->id_kelas }}" {{ $s->id_kelas == $k->id_kelas ? 'selected' : '' }}>
                                                            {{ $k->nama_kelas }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                            </div>
                                            <div class="col-12">
                                                <label class="form-label">Alamat</label>
                                                <textarea class="form-control" name="alamat" rows="2">{{ $s->alamat }}</textarea>
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label">RT</label>
                                                <input type="text" class="form-control" name="rt" value="{{ $s->rt }}">
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label">RW</label>
                                                <input type="text" class="form-control" name="rw" value="{{ $s->rw }}">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">Tanggal Masuk</label>
                                                <input type="date" class="form-control" name="tgl_masuk" value="{{ $s->tgl_masuk }}">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                                        <button type="submit" class="btn btn-primary">Simpan Perubahan</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                        @empty
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted">
                                <i class="fas fa-user-graduate fa-3x mb-3 d-block"></i>
                                Belum ada data siswa.
                            </td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Modal Add -->
    <div class="modal fade" id="addModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <form action="{{ route('siswa.store') }}" method="POST" class="modal-content">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Siswa Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body overflow-auto" style="max-height: 70vh;">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label required">Nama Lengkap</label>
                            <input type="text" class="form-control" name="nama" required placeholder="Ahmad Fauzi">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">NIPD</label>
                            <input type="text" class="form-control" name="nipd">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label required">Jenis Kelamin</label>
                            <select class="form-select" name="jk" required>
                                <option value="">-- Pilih --</option>
                                <option value="Laki-laki">Laki-laki</option>
                                <option value="Perempuan">Perempuan</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">NISN</label>
                            <input type="text" class="form-control" name="nisn">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">NIK</label>
                            <input type="text" class="form-control" name="nik">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Tempat Lahir</label>
                            <input type="text" class="form-control" name="tempat_lahir">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Tanggal Lahir</label>
                            <input type="date" class="form-control" name="tanggal_lahir">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Agama</label>
                            <input type="text" class="form-control" name="agama">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Tingkatan</label>
                            <input type="text" class="form-control" name="tingkatan" placeholder="Contoh: SD">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Kelas</label>
                            <select class="form-select" name="id_kelas">
                                <option value="">-- Pilih Kelas --</option>
                                @foreach($kelasList as $k)
                                    <option value="{{ $k->id_kelas }}">{{ $k->nama_kelas }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-12">
                            <label class="form-label">Alamat</label>
                            <textarea class="form-control" name="alamat" rows="2"></textarea>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">RT</label>
                            <input type="text" class="form-control" name="rt">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">RW</label>
                            <input type="text" class="form-control" name="rw">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Tanggal Masuk</label>
                            <input type="date" class="form-control" name="tgl_masuk">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Tambah Siswa</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Import -->
    <div class="modal fade" id="importModal" tabindex="-1">
        <div class="modal-dialog">
            <form action="{{ route('siswa.import') }}" method="POST" enctype="multipart/form-data" class="modal-content">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Import Data Siswa</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="alert alert-info small">
                        <i class="fas fa-info-circle me-1"></i> Gunakan file Excel (.xlsx) dengan struktur kolom yang benar sesuai template.
                        <hr>
                        <div class="d-flex justify-content-between align-items-center">
                            <span><strong>Template:</strong> Download file contoh terbaru:</span>
                            <a href="{{ route('siswa.download_template') }}" class="btn btn-sm btn-light border">
                                <i class="fas fa-file-excel me-1 text-success"></i> Download Template
                            </a>
                        </div>
                        <hr>
                        <strong>Note:</strong> Di dalam Excel sudah ada dropdown otomatis untuk <strong>Jenis Kelamin</strong> dan <strong>Kelas</strong> berdasarkan data sekarang.
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Pilih File Excel (.xlsx)</label>
                        <input type="file" class="form-control" name="file" required accept=".xlsx">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-success">Mulai Import</button>
                </div>
            </form>
        </div>
    </div>
@endsection
