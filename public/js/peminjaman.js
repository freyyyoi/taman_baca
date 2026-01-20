document.addEventListener('DOMContentLoaded', function() {
    // Book Dropdown Functionality
    const gantiBukuBtn = document.getElementById('gantiBukuBtn');
    const bookDropdown = document.getElementById('bookDropdown');

    if (gantiBukuBtn && bookDropdown) {
        // Toggle dropdown ketika tombol ditekan
        gantiBukuBtn.addEventListener('click', function(e) {
            e.stopPropagation();
            const isVisible = bookDropdown.style.display === 'block';
            bookDropdown.style.display = isVisible ? 'none' : 'block';

            // Update icon tombol
            const icon = this.querySelector('i');
            icon.className = isVisible ? 'fas fa-exchange-alt me-1' : 'fas fa-times me-1';
        });

        // Handle pemilihan buku dari dropdown
        const dropdownItems = document.querySelectorAll('.dropdown-item');
        dropdownItems.forEach(item => {
            item.addEventListener('click', function() {
                const bookId = this.getAttribute('data-book-id');
                const bookTitle = this.getAttribute('data-book-title');
                const bookAuthor = this.getAttribute('data-book-author');
                const bookStock = this.getAttribute('data-book-stock');
                const bookCover = this.getAttribute('data-book-cover');

                // Update selected book display
                const selectedBookCard = document.querySelector('.book-selection-card');
                const coverPreview = selectedBookCard.querySelector('.book-cover-preview');
                
                // Update cover (URL Asset Laravel diperhitungkan di JS ini)
                if (bookCover) {
                    const img = coverPreview.querySelector('img');
                    const placeholder = coverPreview.querySelector('.cover-placeholder');
                    
                    // Ambil base URL asset dari img yang sudah ada atau hardcode path
                    const assetPath = "{{ asset('assets/img/books/') }}/" + bookCover;

                    if (img) {
                        img.src = assetPath;
                        img.style.display = 'block';
                        img.alt = bookTitle;
                    }
                    if (placeholder) {
                        placeholder.style.display = 'none';
                    }
                } else {
                    const img = coverPreview.querySelector('img');
                    const placeholder = coverPreview.querySelector('.cover-placeholder');
                    
                    if (img) img.style.display = 'none';
                    if (placeholder) placeholder.style.display = 'flex';
                }

                // Update info
                selectedBookCard.querySelector('.book-title-preview').textContent = bookTitle;
                selectedBookCard.querySelector('.book-author-preview').textContent = 'Oleh: ' + bookAuthor;
                selectedBookCard.querySelector('.text-success').innerHTML = 
                    '<i class="fas fa-check-circle me-1"></i>Stok tersedia: ' + bookStock;

                // Update hidden input
                document.getElementById('selected_book_id').value = bookId;

                // Sembunyikan dropdown
                bookDropdown.style.display = 'none';
                gantiBukuBtn.querySelector('i').className = 'fas fa-exchange-alt me-1';

                // Show success message
                showTempMessage('Buku berhasil diganti menjadi: ' + bookTitle, 'success');
            });
        });

        // Close dropdown ketika klik di luar
        document.addEventListener('click', function(e) {
            if (!gantiBukuBtn.contains(e.target) && !bookDropdown.contains(e.target)) {
                bookDropdown.style.display = 'none';
                const icon = gantiBukuBtn.querySelector('i');
                if (icon) icon.className = 'fas fa-exchange-alt me-1';
            }
        });
    }

    // Fungsi untuk menampilkan pesan sementara
    function showTempMessage(message, type) {
        // Hapus alert temporary sebelumnya jika ada
        const existingAlert = document.querySelector('.alert[data-temp="true"]');
        if (existingAlert) {
            existingAlert.remove();
        }

        const alertClass = type === 'success' ? 'alert-success' : 'alert-danger';
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert ${alertClass} alert-dismissible fade show`;
        alertDiv.setAttribute('data-temp', 'true');
        alertDiv.innerHTML = `
            <i class="fas ${type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'} me-2"></i>
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;

        // Sisipkan sebelum form
        const formSection = document.querySelector('.form-section');
        const firstChild = formSection.firstChild;
        formSection.insertBefore(alertDiv, firstChild);

        // Auto remove setelah 3 detik
        setTimeout(() => {
            if (alertDiv.parentNode) {
                alertDiv.remove();
            }
        }, 3000);
    }

    // Date validation
    const tanggalPinjam = document.querySelector('input[name="tanggal_pinjam"]');
    const batasPengembalian = document.querySelector('input[name="batas_pengembalian"]');

    if (tanggalPinjam && batasPengembalian) {
        tanggalPinjam.addEventListener('change', function() {
            const minDate = new Date(this.value);
            minDate.setDate(minDate.getDate() + 1);
            batasPengembalian.min = minDate.toISOString().split('T')[0];

            // Set default batas pengembalian 7 hari setelah tanggal pinjam
            const defaultDate = new Date(this.value);
            defaultDate.setDate(defaultDate.getDate() + 7);
            batasPengembalian.value = defaultDate.toISOString().split('T')[0];
        });
    }

    // Phone number validation (Native JS preserved)
    const noTelpInput = document.querySelector('input[name="no_telp"]');
    if (noTelpInput) {
        noTelpInput.addEventListener('input', function() {
            this.value = this.value.replace(/[^0-9]/g, '');
            if (this.value.length < 10) {
                this.setCustomValidity('Nomor telepon minimal 10 digit');
            } else if (this.value.length > 15) {
                this.setCustomValidity('Nomor telepon maksimal 15 digit');
            } else {
                this.setCustomValidity('');
            }
        });

        noTelpInput.addEventListener('keydown', function(e) {
            if (!/[\d]|Backspace|Delete|ArrowLeft|ArrowRight|Tab/.test(e.key)) {
                e.preventDefault();
            }
        });

        noTelpInput.addEventListener('paste', function(e) {
            const pasteData = e.clipboardData.getData('text');
            if (!/^\d+$/.test(pasteData)) {
                e.preventDefault();
            }
        });
    }
});