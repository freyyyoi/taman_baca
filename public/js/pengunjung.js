document.addEventListener('DOMContentLoaded', function () {
    const form = document.querySelector('form');

    if (form) {
        form.addEventListener('submit', function (e) {
            const telepon = document.getElementById('telepon')?.value;
            const setuju = document.getElementById('setuju')?.checked;

            if (telepon && !/^[0-9]{10,15}$/.test(telepon)) {
                alert('Nomor telepon harus terdiri dari 10-15 angka');
                e.preventDefault();
                return;
            }

            if (!setuju) {
                alert('Anda harus menyetujui pengumpulan data');
                e.preventDefault();
                return;
            }
        });
    }

    const navbarToggler = document.querySelector('.navbar-toggler');
    const navbarCollapse = document.querySelector('.navbar-collapse');

    if (navbarToggler && navbarCollapse) {
        navbarToggler.addEventListener('click', function () {
            navbarCollapse.classList.toggle('show');
        });

        document.addEventListener('click', function (event) {
            if (
                !navbarToggler.contains(event.target) &&
                !navbarCollapse.contains(event.target)
            ) {
                navbarCollapse.classList.remove('show');
            }
        });
    }
});
