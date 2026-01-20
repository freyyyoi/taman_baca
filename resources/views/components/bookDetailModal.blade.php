<div class="modal fade book-detail-modal" id="bookDetailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Detail Buku</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                    aria-label="Close"></button>
            </div>

            <div class="modal-body">
                <div class="book-detail-content">
                    <div class="book-detail-cover">
                        <img id="detailCover" src="" alt="Cover Buku">
                    </div>

                    <div class="book-detail-info">
                        <h2 class="book-detail-title" id="detailTitle"></h2>
                        <p class="book-detail-author" id="detailAuthor"></p>

                        <div class="book-detail-meta">
                            <div class="meta-item">
                                <span class="meta-label">Penerbit</span>
                                <span class="meta-value" id="detailPublisher"></span>
                            </div>
                            <div class="meta-item">
                                <span class="meta-label">Tahun Terbit</span>
                                <span class="meta-value" id="detailYear"></span>
                            </div>
                            <div class="meta-item">
                                <span class="meta-label">ISBN</span>
                                <span class="meta-value" id="detailIsbn"></span>
                            </div>
                            <div class="meta-item">
                                <span class="meta-label">Kategori</span>
                                <span class="meta-value" id="detailCategory"></span>
                            </div>
                            <div class="meta-item">
                                <span class="meta-label">Jumlah Halaman</span>
                                <span class="meta-value" id="detailPages"></span>
                            </div>
                            <div class="meta-item">
                                <span class="meta-label">Stok Tersedia</span>
                                <span class="meta-value" id="detailStock"></span>
                            </div>
                        </div>

                        <div class="book-detail-description">
                            <div class="description-label">Deskripsi Buku</div>

                            <div class="book-description-container">
                                <div class="book-description collapsed" id="detailDescription"></div>

                                <button type="button" class="read-more-btn" id="readMoreBtn"
                                    onclick="toggleReadMore()">
                                    <span>Baca Selengkapnya</span>
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                        </div>

                        <div class="book-detail-actions">
                            <button class="btn-borrow" id="btnBorrow" onclick="borrowBook()">
                                <i class="fas fa-hand-holding me-2"></i>Pinjam Buku
                            </button>

                            <button class="btn-close-modal" data-bs-dismiss="modal">
                                <i class="fas fa-times me-2"></i>Tutup
                            </button>
                        </div>

                    </div>

                </div>
            </div>

        </div>
    </div>
</div>
