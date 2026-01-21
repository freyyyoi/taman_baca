document.addEventListener('DOMContentLoaded', function() {
    const confirmModalEl = document.getElementById('confirmPelunasanModal');
    if (confirmModalEl) {
        const modal = new bootstrap.Modal(confirmModalEl);
        modal.show();
    }

    const tableWrapper = document.querySelector('.table-responsive');
    if (tableWrapper && tableWrapper.scrollWidth > tableWrapper.clientWidth) {
        const header = document.querySelector('.card-header');
        if (header) {
            const indicator = document.createElement('div');
            indicator.className = 'text-muted small ms-auto';
            indicator.innerHTML = '<i class="fas fa-arrows-left-right me-1"></i> Geser tabel';
            header.appendChild(indicator);
        }
    }

    setTimeout(function() {
        document.querySelectorAll('.alert-dismissible').forEach(alert => {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 5000);
});

function showDetail(data) {
    const detailContent = document.getElementById('detailContent');
    const modal = new bootstrap.Modal(document.getElementById('detailModal'));

    let statusBadge = "";
    let statusKeterangan = "";

    if (data.status_terlambat === "Terlambat") {
        statusBadge = `<span class="badge bg-danger"><i class="fas fa-exclamation-triangle me-1"></i> Terlambat</span>`;
        statusKeterangan = `
            <div class="alert alert-danger mt-2">
                <i class="fas fa-exclamation-circle me-2"></i>
                Peminjaman ini terlambat! Akan dikenakan denda.
            </div>
        `;
    } else if (data.status === "Dipinjam") {
        statusBadge = `<span class="badge bg-warning text-dark">Dipinjam</span>`;
    } else {
        statusBadge = `<span class="badge bg-success">Dikembalikan</span>`;
    }

    let totalDenda = data.total_denda_terkini ?? data.total_denda ?? 0;
    let sudahDibayar = data.sudah_dibayar ?? 0;
    let sisaDenda = data.sisa_denda_terkini ?? Math.max(0, totalDenda - sudahDibayar);
    let hariTerlambat = data.hari_terlambat ?? 0;

    let dendaInfo = "";
    if (totalDenda > 0) {
        dendaInfo = `
            <tr>
                <td><strong>Total Denda</strong></td>
                <td class="text-warning fw-bold">Rp ${new Intl.NumberFormat("id-ID").format(totalDenda)}</td>
            </tr>
            <tr>
                <td><strong>Sudah Dibayar</strong></td>
                <td class="text-success fw-bold">Rp ${new Intl.NumberFormat("id-ID").format(sudahDibayar)}</td>
            </tr>
            <tr>
                <td><strong>Sisa Denda</strong></td>
                <td class="text-danger fw-bold">Rp ${new Intl.NumberFormat("id-ID").format(sisaDenda)}</td>
            </tr>
        `;
        if (hariTerlambat > 0) {
            dendaInfo += `
                <tr>
                    <td><strong>Keterlambatan</strong></td>
                    <td>${hariTerlambat} hari</td>
                </tr>
            `;
        }
    }

    let peminjamInfo = `
        <tr><td><strong>Nama</strong></td><td>${data.nama_user}</td></tr>
        <tr><td><strong>Telepon</strong></td><td>${data.no_telp}</td></tr>
        <tr><td><strong>Jenis Kelamin</strong></td><td>${data.jenis_kelamin}</td></tr>
    `;

    if (data.id_siswa) {
        peminjamInfo = `
            <tr><td><strong>Peminjam</strong></td><td><span class="badge bg-success small">SISWA</span></td></tr>
            <tr><td><strong>Nama</strong></td><td>${data.nama_siswa || data.nama_user}</td></tr>
            <tr><td><strong>NISN</strong></td><td>${data.nisn || '-'}</td></tr>
            <tr><td><strong>Jenis Kelamin</strong></td><td>${data.jenis_kelamin}</td></tr>
        `;
    }

    detailContent.innerHTML = `
        <div class="row">
            <div class="col-md-6">
                <h6>Data Buku</h6>
                <table class="table table-sm">
                    <tr><td><strong>Judul</strong></td><td>${data.judul}</td></tr>
                    <tr><td><strong>Penulis</strong></td><td>${data.penulis}</td></tr>
                    <tr>
                        <td><strong>Jumlah Pinjam</strong></td>
                        <td><span class="badge bg-info">${data.jumlah_pinjam} buku</span></td>
                    </tr>
                </table>
            </div>

            <div class="col-md-6">
                <h6>Data Peminjam</h6>
                <table class="table table-sm">
                    ${peminjamInfo}
                </table>
            </div>
        </div>

        <div class="row mt-3">
            <div class="col-md-6">
                <h6>Info Peminjaman</h6>
                ${statusKeterangan}
                <table class="table table-sm">
                    <tr><td><strong>Tanggal Pinjam</strong></td><td>${new Date(data.tanggal_pinjam).toLocaleDateString("id-ID")}</td></tr>
                    <tr><td><strong>Batas Kembali</strong></td><td>${new Date(data.batas_pengembalian).toLocaleDateString("id-ID")}</td></tr>
                    <tr><td><strong>Tanggal Kembali</strong></td><td>${data.tanggal_kembali ? new Date(data.tanggal_kembali).toLocaleDateString("id-ID") : "-"}</td></tr>
                    <tr><td><strong>Status</strong></td><td>${statusBadge}</td></tr>
                    ${dendaInfo}
                </table>
            </div>

            <div class="col-md-6">
                <h6>Alamat</h6>
                <p>${data.alamat}</p>
            </div>
        </div>
    `;

    modal.show();
}

function showBayarDenda(id, sisaDenda) {
    console.log('ID Peminjaman:', id);
    console.log('Sisa Denda:', sisaDenda);
    
    // Inisialisasi Modal & Elemen
    const modalEl = document.getElementById('bayarDendaModal');
    // Gunakan getOrCreateInstance agar tidak duplicate instance error
    const modal = bootstrap.Modal.getOrCreateInstance(modalEl);

    const idInput = document.getElementById('peminjaman_id');
    const totalDendaInput = document.getElementById('totalDenda');
    const jumlahBayarInput = document.getElementById('jumlahBayar');
    const sisaDendaInput = document.getElementById('sisaDenda');
    const sisaAwalInput = document.getElementById('sisaDendaAwal');
    const form = document.getElementById('bayarDendaForm');

    if (!form.dataset.template) {
        form.dataset.template = form.getAttribute('action');
    }

    let rawAction = form.dataset.template;
    let newAction = rawAction.replace(':id', id);

    form.setAttribute('action', newAction);
    
    console.log('Form Action Updated to:', newAction); 

    function formatRupiah(num) {
        return "Rp " + num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
    }

    idInput.value = id;
    sisaAwalInput.value = sisaDenda;
    totalDendaInput.value = formatRupiah(sisaDenda);
    
    jumlahBayarInput.value = "";
    jumlahBayarInput.classList.remove("is-invalid");
    sisaDendaInput.value = formatRupiah(sisaDenda); 

    function updateSisa() {
        let bayar = parseInt(jumlahBayarInput.value) || 0;
        let sisa = parseInt(sisaAwalInput.value) || 0;

        let akhir = Math.max(0, sisa - bayar);

        sisaDendaInput.value = formatRupiah(akhir);

        if (bayar > sisa) {
            jumlahBayarInput.classList.add("is-invalid");
        } else {
            jumlahBayarInput.classList.remove("is-invalid");
        }
    }

    jumlahBayarInput.removeEventListener("input", updateSisa);
    jumlahBayarInput.addEventListener("input", updateSisa);

    // Handle Submit
    form.onsubmit = function(e) {
        let bayar = parseInt(jumlahBayarInput.value);
        let sisa = parseInt(sisaAwalInput.value);

        if (isNaN(bayar) || bayar <= 0) {
            alert("Jumlah bayar minimal 1 rupiah");
            e.preventDefault();
            return false;
        }

        if (bayar > sisa) {
            alert("Jumlah bayar melebihi sisa denda!");
            jumlahBayarInput.classList.add("is-invalid");
            e.preventDefault();
            return false;
        }
    };

    modal.show();

    setTimeout(() => jumlahBayarInput.focus(), 300);
}


setTimeout(() => {
    document.querySelectorAll(".alert").forEach(alert => {
        new bootstrap.Alert(alert).close();
    });
}, 5000);
