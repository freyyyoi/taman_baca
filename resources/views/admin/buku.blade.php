@extends('layouts.admin')

@section('titleAdmin', 'Manajemen Buku')

@push('adminStyle')
<link rel="stylesheet" href="{{ asset('assets/css/bukuAdmin.css') }}">
<link rel="stylesheet" href="{{ asset('assets/css/dashboard.css') }}">  
@endpush

@section('content')
    <div class="container pt-4">
        <div class="d-flex justify-content-between align-items-center pb-2 mb-3 border-bottom">
            <h1 class="h2" style="color: var(--primary);">Manajemen Buku</h1>
            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#tambahBukuModal">
                <i class="fas fa-plus me-2"></i>Tambah Buku
            </button>
        </div>

        @if (session('success'))
            <div class="alert alert-success alert-dismissible fade show">
                <i class="fas fa-check-circle me-2"></i> {{ session('success') }}
                <button class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif

        @if (session('error'))
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="fas fa-exclamation-circle me-2"></i> {{ session('error') }}
                <button class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif

        <div class="card table-card">
            <div class="card-header">
                <i class="fas fa-list me-2"></i> Daftar Buku
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Cover</th>
                                <th>Judul</th>
                                <th>Penulis</th>
                                <th>Kategori</th>
                                <th>Penerbit</th>
                                <th>Tahun</th>
                                <th>ISBN</th>
                                <th>Stok</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>

                        <tbody>
                            @forelse($buku as $index => $row)
                                <tr>
                                    <td>{{ $index + 1 }}</td>

                                    <td>
                                        @if ($row->cover)
                                            <img src="{{ asset('assets/img/books/' . $row->cover) }}" class="img-thumbnail"
                                                style="width:60px;height:80px;object-fit:cover;"
                                                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                        @endif

                                        <div class="bg-light d-flex align-items-center justify-content-center {{ $row->cover ? 'd-none' : '' }}"
                                            style="width:60px;height:80px;">
                                            <i class="fas fa-book text-muted"></i>
                                        </div>
                                    </td>

                                    <td>{{ $row->judul }}</td>
                                    <td>{{ $row->penulis ?? '-' }}</td>

                                    <td>
                                        @if ($row->kategori)
                                            <span class="badge" style="background-color: #2c5aa0; color: #ffffff;">{{ $row->kategori }}</span>
                                        @else
                                            <span class="badge bg-secondary">Tidak Berkategori</span>
                                        @endif
                                    </td>

                                    <td>{{ $row->penerbit ?? '-' }}</td>
                                    <td>{{ $row->tahun_terbit ?? '-' }}</td>
                                    <td>{{ $row->isbn ?? '-' }}</td>

                                    <td>
                                        <span class="badge bg-{{ $row->stok > 0 ? 'success' : 'danger' }}">
                                            {{ $row->stok }} Tersedia
                                        </span>
                                    </td>

                                    <td class="action-buttons">
                                        <button class="btn btn-warning btn-sm" onclick='editBuku(@json($row))'>
                                            <i class="fas fa-edit"></i>
                                        </button>

                                        <form action="{{ route('buku.delete', $row->id_buku) }}" method="POST"
                                            class="d-inline" onsubmit="return confirm('Yakin ingin hapus buku?')">
                                            @csrf @method('DELETE')
                                            <button class="btn btn-danger btn-sm">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>

                            @empty
                                <tr>
                                    <td colspan="10" class="text-center text-muted py-4">
                                        <i class="fas fa-book fa-2x mb-3 d-block"></i>
                                        Belum ada buku
                                    </td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="modal fade" id="tambahBukuModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Tambah Buku Baru</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <form action="{{ route('buku.store') }}" method="POST" enctype="multipart/form-data">
                        @csrf
                        <div class="modal-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Judul <span class="text-danger">*</span></label>
                                    <input type="text" name="judul" class="form-control" required>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Penulis</label>
                                    <input type="text" name="penulis" class="form-control" placeholder="Opsional">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Penerbit</label>
                                    <input type="text" name="penerbit" class="form-control" placeholder="Opsional">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Tahun Terbit</label>
                                    <input type="number" name="tahun_terbit" class="form-control" min="1900"
                                        max="{{ date('Y') }}" value="{{ date('Y') }}">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">ISBN</label>
                                    <input type="text" name="isbn" class="form-control" placeholder="Contoh: 978-363-xxx-xxx-x">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Stok</label>
                                    <input type="number" name="stok" class="form-control" value="1" min="0">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Jumlah Halaman</label>
                                    <input type="number" name="jumlah_halaman" class="form-control" placeholder="Contoh: 100">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Cover Buku</label>
                                    <input type="file" name="cover" class="form-control" accept="image/*">
                                    <small class="text-muted">Format: JPG, PNG, JPEG (Maks. 2MB)</small>
                                </div>

                                <div class="col-12">
                                    <label class="form-label">Resume</label>
                                    <textarea name="resume" class="form-control" rows="3" placeholder="Deskripsi singkat tentang buku..."></textarea>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Kategori</label>
                                    <select name="id_kategori" class="form-select">
                                        <option value="">Pilih Kategori</option>
                                        @foreach ($kategori as $k)
                                            <option value="{{ $k->id_kategori }}">{{ $k->nama_kategori }}</option>
                                        @endforeach
                                    </select>
                                </div>

                            </div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                            <button class="btn btn-primary"><i class="fas fa-save me-1"></i>Simpan</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editBukuModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title">Edit Buku</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <form id="formEditBuku" method="POST" enctype="multipart/form-data">
                        @csrf
                        @method('PUT')
                        <div class="modal-body">
                            <input type="hidden" id="edit_id">
                            <input type="hidden" id="current_cover">

                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Judul</label>
                                    <input type="text" id="edit_judul" name="judul" class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Penulis</label>
                                    <input type="text" id="edit_penulis" name="penulis" class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Penerbit</label>
                                    <input type="text" id="edit_penerbit" name="penerbit" class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Tahun Terbit</label>
                                    <input type="number" id="edit_tahun_terbit" name="tahun_terbit"
                                        class="form-control" min="1900" max="{{ date('Y') }}">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">ISBN</label>
                                    <input type="text" name="isbn" id="edit_isbn" class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Stok</label>
                                    <input type="number" name="stok" id="edit_stok" class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Jumlah Halaman</label>
                                    <input type="number" name="jumlah_halaman" id="edit_jumlah_halaman"
                                        class="form-control">
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Cover Buku</label>
                                    <input type="file" name="cover" class="form-control" accept="image/*">
                                    <div id="currentCoverPreview" class="mt-2"></div>
                                </div>

                                <div class="col-12">
                                    <label class="form-label">Resume</label>
                                    <textarea name="resume" id="edit_resume" class="form-control" rows="3"></textarea>
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label">Kategori</label>
                                    <select name="id_kategori" id="edit_id_kategori" class="form-select">
                                        <option value="">Tidak ada</option>
                                        @foreach ($kategori as $k)
                                            <option value="{{ $k->id_kategori }}">{{ $k->nama_kategori }}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="modal-footer">
                            <button class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                            <button class="btn btn-primary"><i class="fas fa-save me-2"></i>Update</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('adminScripts')
    <script src="{{ asset('js/manajemenBuku.js')  }}"></script>
@endpush