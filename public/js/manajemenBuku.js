function editBuku(buku) {

    document.getElementById("formEditBuku").action =
        `/admin/buku/${buku.id_buku}`;

    document.getElementById('edit_id').value = buku.id_buku;
    document.getElementById('edit_judul').value = buku.judul;
    document.getElementById('edit_penulis').value = buku.penulis || '';
    document.getElementById('edit_penerbit').value = buku.penerbit || '';
    document.getElementById('edit_tahun_terbit').value = buku.tahun_terbit || '';
    document.getElementById('edit_isbn').value = buku.isbn || '';
    document.getElementById('edit_stok').value = buku.stok;
    document.getElementById('edit_jumlah_halaman').value = buku.jumlah_halaman || '';
    document.getElementById('edit_resume').value = buku.resume || '';
    document.getElementById('edit_id_kategori').value = buku.id_kategori || '';

    document.getElementById('current_cover').value = buku.filename || '';

    const preview = document.getElementById('currentCoverPreview');
    if (buku.filename) {
        preview.innerHTML = `
            <div class="d-flex align-items-center">
                <img src="/assets/img/books/${buku.filename}" 
                    alt="Cover Saat Ini" 
                    style="width: 60px; height: 80px; object-fit: cover;" 
                    class="me-2">
                <small class="text-muted">Cover saat ini</small>
            </div>
        `;
    } else {
        preview.innerHTML = `<small class="text-muted">Tidak ada cover</small>`;
    }

    const editModal = new bootstrap.Modal(document.getElementById('editBukuModal'));
    editModal.show();
}

document.getElementById('tambahBukuModal')?.addEventListener('hidden.bs.modal', function () {
    this.querySelector('form').reset();
});

document.getElementById('editBukuModal')?.addEventListener('hidden.bs.modal', function () {
    document.getElementById('formEditBuku').reset();
    document.getElementById('currentCoverPreview').innerHTML = '';
});
