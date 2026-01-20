<section class="container my-5">
    <div class="row">
        <div class="col-12">
            <h2 class="section-title">Buku Terbaru</h2>
        </div>
    </div>

    <div class="book-grid">
        @if($bukuBaru->count() > 0)
            @foreach($bukuBaru as $buku)
                <div class="book-card" onclick="showBookDetail(@js($buku))">

                    <div class="book-cover">
                        @if($buku->cover)
                            <img src="{{ asset('assets/img/books/' . $buku->cover) }}"
                                alt="{{ $buku->judul }}"
                                onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                        @endif

                        <div class="cover-placeholder {{ $buku->cover ? 'd-none' : '' }}">
                            <i class="fas fa-book fa-3x mb-3"></i>
                            <br>
                            <strong>{{ $buku->judul }}</strong>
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
                    </div>

                </div>
            @endforeach
        @else
            <div class="col-12 text-center py-5">
                <p class="text-muted">Belum ada buku dalam koleksi</p>
            </div>
        @endif
    </div>
</section>
