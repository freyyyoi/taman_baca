<section class="container my-5">
    <div class="book-grid">

        @forelse ($data['books'] as $buku)
            <div class="book-card" onclick="showBookDetail(@js($buku))">

                <div class="book-cover">

                    {{-- Cover --}}
                    @if ($buku->cover)
                        <img src="{{ asset('assets/img/books/' . $buku->cover) }}" alt="{{ $buku->judul }}"
                            onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                    @endif

                    {{-- Placeholder --}}
                    <div class="cover-placeholder {{ $buku->cover ? 'd-none' : '' }}">
                        <i class="fas fa-book fa-3x mb-3"></i>
                        <strong>{{ $buku->judul }}</strong>
                    </div>

                    {{-- Badge Kategori --}}
                    @if ($buku->nama_kategori)
                        <div class="category-badge">
                            {{ $buku->nama_kategori }}
                        </div>
                    @endif

                </div>

                {{-- Info --}}
                <div class="book-info">
                    <div class="book-title">{{ $buku->judul }}</div>
                    <div class="book-author">{{ $buku->penulis }}</div>

                    @if ($buku->nama_kategori)
                        <div class="book-category">
                            <i class="fas fa-tag me-1"></i>{{ $buku->nama_kategori }}
                        </div>
                    @endif

                    <div class="book-meta">
                        <span>Tahun: {{ $buku->tahun_terbit }}</span>

                        <span class="book-status {{ $buku->stok > 0 ? 'status-available' : 'status-borrowed' }}">
                            {{ $buku->stok > 0 ? 'Tersedia' : 'Dipinjam' }}
                        </span>
                    </div>
                </div>

            </div>

        @empty

            <div class="col-12 text-center py-5">
                <i class="fas fa-book fa-4x text-muted mb-3"></i>
                <h4 class="text-muted">Tidak ada buku ditemukan</h4>
                <p class="text-muted">Coba ubah kata kunci pencarian atau filter kategori</p>
                <a href="{{ route('koleksi') }}" class="btn btn-primary">Lihat Semua Buku</a>
            </div>
        @endforelse

    </div>
</section>