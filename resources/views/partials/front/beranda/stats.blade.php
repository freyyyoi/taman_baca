<section class="stats-section">
    <div class="container">
        <div class="row text-center">
            <div class="col-md-4">
                <div class="stat-item">
                    <span class="stat-number">{{ $stats['total_buku'] }}</span>
                    <span class="stat-label">Judul Buku</span>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-item">
                    <span class="stat-number">{{ $stats['total_pengunjung'] }}</span>
                    <span class="stat-label">Pengunjung</span>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-item">
                    <span class="stat-number">{{ $stats['total_dipinjam'] }}</span>
                    <span class="stat-label">Sedang Dipinjam</span>
                </div>
            </div>
        </div>
    </div>
</section>
