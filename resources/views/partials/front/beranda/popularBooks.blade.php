<section class="container my-5">
    <div class="row">
        <div class="col-12">
            <h2 class="section-title">Buku Populer</h2>
        </div>
    </div>

    <div class="book-grid">
        @if ($bukuPopuler->count() > 0)
            @foreach ($bukuPopuler as $buku)
                <div class="book-card" onclick="showBookDetail(@js($buku))">
                    <div class="book-cover">
                        @if ($buku->cover)
                            <img src="{{ asset('assets/img/books/' . $buku->cover) }}" alt="{{ $buku->judul }}"
                                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                        @endif

                        <div class="cover-placeholder {{ $buku->cover ? 'd-none' : '' }}">
                            <i class="fas fa-book fa-3x mb-3"></i>
                            <br>
                            <strong>{{ $buku->judul }}</strong>
                        </div>

                        {{-- Badge Popularitas --}}
                        <div class="position-absolute top-0 end-0 m-2">
                            <span class="badge bg-warning text-dark">
                                <i class="fas fa-fire me-1"></i>
                                {{ $buku->total_pinjam }}x
                            </span>
                        </div>
                    </div>

                    <div class="book-info">
                        <div class="book-title">{{ $buku->judul }}</div>
                        <div class="book-author">{{ $buku->penulis }}</div>

                        <div class="book-meta">
                            <span>Tahun: {{ $buku->tahun_terbit }}</span>

                            <span class="book-status {{ $buku->stok > 0 ? 'status-available' : 'status-borrowed' }}">
                                {{ $buku->stok > 0 ? 'Tersedia' : 'Dipinjam' }}
                            </span>
                        </div>

                        <div class="mt-2">
                            <small class="text-muted">
                                <i class="fas fa-hand-holding me-1"></i>
                                Dipinjam {{ $buku->total_pinjam }} kali
                            </small>
                        </div>
                    </div>

                </div>
            @endforeach
        @else
            <div class="col-12 text-center py-5">
                <p class="text-muted">Belum ada data buku populer</p>
            </div>
        @endif
    </div>
</section>
