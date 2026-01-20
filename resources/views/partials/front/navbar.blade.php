<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container">
        <a class="navbar-brand" href="{{ route('home') }}">
            <img src="{{ asset('assets/img/Logo_TBM.png') }}" alt="Logo Perpustakaan">
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item">
                    <a class="nav-link {{ request()->is('/') ? 'active' : '' }}" href="{{ url('/') }}">Beranda</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link {{ request()->is('koleksi*') ? 'active' : '' }}" href="{{ url('/koleksi') }}">
                        Koleksi Buku
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link {{ request()->is('pengunjung*') ? 'active' : '' }}" href="{{ url('/pengunjung') }}">
                        Form Pengunjung
                    </a>
                </li>
            </ul>

            <div class="search-box">
                <i class="fas fa-search text-muted"></i>
                <input type="text" placeholder="Cari buku..." id="navbarSearch">
            </div>
            
            
        </div>
    </div>
</nav>

@push('scripts')
    <script src="{{ asset('js/search.js') }}"></script>
@endpush