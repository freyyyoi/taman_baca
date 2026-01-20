const navbarSearch = document.getElementById('navbarSearch');

if (navbarSearch) {
    navbarSearch.addEventListener('keypress', function (e) {
        if (e.key === 'Enter') {
            const searchTerm = this.value.trim();

            if (searchTerm !== '') {
                const url = `/koleksi?search=${encodeURIComponent(searchTerm)}`;
                window.location.href = url;
            }
        }
    });
}