<section class="container">
    <div class="filter-section">

        <form method="GET" action="{{ url('/koleksi') }}" class="row g-3" id="filterForm">
            <div class="col-md-5">
                <label for="search" class="form-label">Cari Buku</label>
                <div class="input-group">
                    <input type="text"
                        name="search"
                        class="form-control"
                        placeholder="Cari buku..."
                        value="{{ $filters['search'] ?? '' }}">

                    <button class="btn btn-primary" type="submit">
                        <i class="fas fa-search"></i> Cari
                    </button>
                </div>
            </div>

            <div class="col-md-5">
                <label for="kategori" class="form-label">Filter Kategori</label>
                <select class="form-select" name="kategori" id="kategoriSelect">
                    <option value="">Semua Kategori</option>

                    @foreach($categories as $kat)
                        <option value="{{ $kat->id_kategori }}"
                            {{ (isset($filters['kategori']) && $filters['kategori'] == $kat->id_kategori) ? 'selected' : '' }}>
                            {{ $kat->nama_kategori }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="col-md-2 d-flex align-items-end">
                <a href="{{ route('koleksi') }}" class="btn btn-outline-secondary w-100">
                    Reset
                </a>
            </div>

        </form>

    </div>
</section>

<script>
document.addEventListener('DOMContentLoaded', function() {
    // Submit form saat kategori berubah
    const kategoriSelect = document.getElementById('kategoriSelect');
    if (kategoriSelect) {
        kategoriSelect.addEventListener('change', function() {
            document.getElementById('filterForm').submit();
        });
    }
});
</script>