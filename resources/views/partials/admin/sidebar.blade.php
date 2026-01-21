<nav class="dashboard-sidebar">
    <div class="dashboard-sidebar-header">
        <img src="{{ asset('assets/img/Logo_TBM.png') }}" class="dashboard-sidebar-logo">
    </div>

    <ul class="nav flex-column p-2">
        <li><a href="{{ route('dashboard') }}"
            class="dashboard-nav-link {{ request()->is('admin') ? 'active' : '' }}">
            <i class="fas fa-tachometer-alt"></i> Dashboard
        </a></li>

        <li><a href="{{ route('admin.buku') }}"
            class="dashboard-nav-link {{ request()->is('admin/buku*') ? 'active' : '' }}">
            <i class="fas fa-book"></i> Kelola Buku
        </a></li>

        <li><a href="{{ route('admin.peminjaman') }}"
            class="dashboard-nav-link {{ request()->is(patterns: 'admin/peminjaman*') ? 'active' : '' }}">
            <i class="fas fa-hand-holding"></i> Peminjaman
        </a></li>

        <li><a href="{{ route('admin.siswa') }}"
            class="dashboard-nav-link {{ request()->is('admin/siswa*') ? 'active' : '' }}">
            <i class="fas fa-user-graduate"></i> Manajemen Siswa
        </a></li>

        <li><a href="{{ route('admin.pengunjung') }}"
            class="dashboard-nav-link {{ request()->is('admin/pengunjung*') ? 'active' : '' }}">
            <i class="fas fa-users"></i> Data Pengunjung
        </a></li>

    </ul>
</nav>
