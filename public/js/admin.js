const menuToggle = document.getElementById('menu-toggle');
const wrapper = document.getElementById('wrapper');

menuToggle.addEventListener('click', () => {
    document.getElementById('sidebar-wrapper').classList.toggle('d-none');
});
