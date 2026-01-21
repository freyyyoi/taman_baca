document.addEventListener('DOMContentLoaded', function() {
    // ===== VARIABLES & INITIALIZATION =====
    let tomSelectSiswa = null;
    
    // ===== MODE TOGGLE: TAMU vs SISWA =====
    const tipeTamu = document.getElementById('tipe_tamu');
    const tipeSiswa = document.getElementById('tipe_siswa');
    const formTamu = document.getElementById('form-tamu');
    const formSiswa = document.getElementById('form-siswa');
    
    // Toggle form visibility based on selected mode
    function toggleMode() {
        const isTamu = tipeTamu.checked;
        
        if (isTamu) {
            formTamu.style.display = 'block';
            formSiswa.style.display = 'none';
            
            // Enable tamu fields, disable siswa fields
            setFieldsRequired(formTamu, true);
            setFieldsRequired(formSiswa, false);
            
            // Clear siswa selection
            if (tomSelectSiswa) {
                tomSelectSiswa.clear();
            } else {
                document.getElementById('select_siswa').value = '';
            }
            document.getElementById('siswa-info').style.display = 'none';
        } else {
            formTamu.style.display = 'none';
            formSiswa.style.display = 'block';
            
            // Enable siswa fields, disable tamu fields
            setFieldsRequired(formTamu, false);
            setFieldsRequired(formSiswa, true);
        }
    }
    
    // Set required attribute for form fields
    function setFieldsRequired(container, isRequired) {
        const inputs = container.querySelectorAll('input, select, textarea');
        inputs.forEach(input => {
            if (isRequired) {
                input.setAttribute('required', 'required');
            } else {
                input.removeAttribute('required');
            }
        });
    }
    
    // Event listeners for mode toggle
    if (tipeTamu && tipeSiswa) {
        tipeTamu.addEventListener('change', toggleMode);
        tipeSiswa.addEventListener('change', toggleMode);
        
        // Initialize on page load
        toggleMode();
    }
    
    // ===== SISWA SELECTION & SEARCH =====
    const selectSiswa = document.getElementById('select_siswa');
    const siswaInfo = document.getElementById('siswa-info');

    if (selectSiswa) {
        // Initialize Tom Select for searching
        tomSelectSiswa = new TomSelect(selectSiswa, {
            create: false,
            sortField: {
                field: "text",
                direction: "asc"
            },
            placeholder: "-- Pilih Siswa --",
            allowEmptyOption: true,
            // Penting: Hilangkan required bawaan browser di input pencarian Tom Select
            // biar nggak muncul tooltip "Fill out this field" yang nyangkut
            onInitialize: function() {
                this.control_input.removeAttribute('required');
            }
        });

        // Event listener for Tom Select
        tomSelectSiswa.on('change', function(value) {
            if (value) {
                // Cari option yang sesuai berdasarkan value (ID Siswa)
                // Ini lebih akurat daripada pakai selectedIndex
                const selectedOption = selectSiswa.querySelector(`option[value="${value}"]`);
                
                if (selectedOption) {
                    const nama = selectedOption.getAttribute('data-nama');
                    const nisn = selectedOption.getAttribute('data-nisn');
                    const kelas = selectedOption.getAttribute('data-kelas');
                    const jk = selectedOption.getAttribute('data-jk');
                    
                    // Update info display
                    document.getElementById('info-nama').textContent = nama || '-';
                    document.getElementById('info-nisn').textContent = nisn || '-';
                    document.getElementById('info-kelas').textContent = kelas || '-';
                    document.getElementById('info-jk').textContent = jk || '-';
                    
                    // Show info card
                    siswaInfo.style.display = 'block';
                }
            } else {
                // Hide info card if no selection
                siswaInfo.style.display = 'none';
            }
        });
    }
    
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