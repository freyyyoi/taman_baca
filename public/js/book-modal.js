let currentBook = null;
let isDescriptionExpanded = false;

function showBookDetail(book) {
    currentBook = book;
    const modal = new bootstrap.Modal(document.getElementById('bookDetailModal'));

    document.getElementById('detailTitle').textContent = book.judul || '-';
    document.getElementById('detailAuthor').textContent = book.penulis
        ? `Oleh: ${book.penulis}`
        : 'Oleh: -';

    document.getElementById('detailPublisher').textContent = book.penerbit || '-';
    document.getElementById('detailYear').textContent = book.tahun_terbit || '-';
    document.getElementById('detailIsbn').textContent = book.isbn || '-';
    document.getElementById('detailPages').textContent = 
        book.jumlah_halaman ? `${book.jumlah_halaman} halaman` : '-';
    document.getElementById('detailStock').textContent =
        book.stok !== null ? `${book.stok} buku tersedia` : '-';

    document.getElementById('detailCategory').textContent = 
        book.nama_kategori && book.nama_kategori.trim() !== ''
        ? book.nama_kategori
        : 'Tidak ada kategori';

    const descriptionElement = document.getElementById('detailDescription');
    const readMoreBtn = document.getElementById('readMoreBtn');

    const description = book.resume && book.resume.trim() !== ''
        ? book.resume
        : 'Tidak ada deskripsi tersedia.';

    descriptionElement.textContent = description;

    isDescriptionExpanded = false;
    descriptionElement.classList.add('collapsed');
    descriptionElement.classList.remove('expanded');
    readMoreBtn.classList.remove('expanded');
    readMoreBtn.innerHTML = '<span>Baca Selengkapnya</span><i class="fas fa-chevron-down"></i>';

    setTimeout(() => {
        const lineHeight = parseInt(getComputedStyle(descriptionElement).lineHeight);
        const maxHeightCollapsed = lineHeight * 3;

        if (descriptionElement.scrollHeight > maxHeightCollapsed) {
            readMoreBtn.style.display = 'flex';
        } else {
            readMoreBtn.style.display = 'none';
            descriptionElement.classList.remove('collapsed');
            descriptionElement.classList.add('expanded');
        }
    }, 100);

    const coverImg = document.getElementById('detailCover');

    if (book.cover) {
        coverImg.src = `/assets/img/books/${book.cover}`;
        coverImg.alt = book.judul || 'Cover Buku';
    } else {
        coverImg.src = '/assets/img/no-cover.png'; 
        coverImg.alt = 'Cover tidak tersedia';
    }

    const btnBorrow = document.getElementById('btnBorrow');

    if (book.stok > 0) {
        btnBorrow.disabled = false;
        btnBorrow.innerHTML = '<i class="fas fa-hand-holding me-2"></i>Pinjam Buku';
    } else {
        btnBorrow.disabled = true;
        btnBorrow.innerHTML = '<i class="fas fa-times me-2"></i>Stok Habis';
    }

    modal.show();
}


function toggleReadMore() {
    const descriptionElement = document.getElementById('detailDescription');
    const readMoreBtn = document.getElementById('readMoreBtn');

    isDescriptionExpanded = !isDescriptionExpanded;

    if (isDescriptionExpanded) {
        descriptionElement.classList.remove('collapsed');
        descriptionElement.classList.add('expanded');
        readMoreBtn.classList.add('expanded');
        readMoreBtn.innerHTML = '<span>Sembunyikan</span><i class="fas fa-chevron-up"></i>';
    } else {
        descriptionElement.classList.remove('expanded');
        descriptionElement.classList.add('collapsed');
        readMoreBtn.classList.remove('expanded');
        readMoreBtn.innerHTML = '<span>Baca Selengkapnya</span><i class="fas fa-chevron-down"></i>';
    }
}

function borrowBook() {
    if (!currentBook) return;

    if (currentBook.stok > 0) {
        window.location.href = `/peminjaman?buku_id=${currentBook.id_buku}`;
    } else {
        alert('Maaf, stok buku ini habis.');
    }
}

document.getElementById('bookDetailModal')?.addEventListener('hidden.bs.modal', function () {
    const descriptionElement = document.getElementById('detailDescription');
    const readMoreBtn = document.getElementById('readMoreBtn');

    descriptionElement.classList.add('collapsed');
    descriptionElement.classList.remove('expanded');
    readMoreBtn.classList.remove('expanded');
    readMoreBtn.innerHTML = '<span>Baca Selengkapnya</span><i class="fas fa-chevron-down"></i>';

    isDescriptionExpanded = false;
});

document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.book-card').forEach(card => {
        card.style.cursor = 'pointer';
    });
});

document.addEventListener('DOMContentLoaded', function () {
    const navbarToggler = document.querySelector('.navbar-toggler');
    const navbarCollapse = document.querySelector('.navbar-collapse');

    if (navbarToggler && navbarCollapse) {
        navbarToggler.addEventListener('click', () => {
            navbarCollapse.classList.toggle('show');
        });

        document.addEventListener('click', event => {
            if (!navbarToggler.contains(event.target) && !navbarCollapse.contains(event.target)) {
                navbarCollapse.classList.remove('show');
            }
        });
    }
});

document.addEventListener('DOMContentLoaded', function () {
    const alertContainer = document.querySelector('.alert-container');
    if (!alertContainer) return;

    setTimeout(() => {
        alertContainer.classList.add('fade-out');

        setTimeout(() => {
            alertContainer.remove();
        }, 500);
    }, 5000);
});

