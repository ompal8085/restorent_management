document.addEventListener("DOMContentLoaded", () => {

    // Scroll animation
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add("show");
            }
        });
    }, { threshold: 0.1 });

    document.querySelectorAll(".scroll-animate")
        .forEach(el => observer.observe(el));

    // Navbar collapse (SAFE)
    const menuToggle = document.getElementById("navbarNav");
    if (menuToggle && typeof bootstrap !== "undefined") {
        const bsCollapse = new bootstrap.Collapse(menuToggle, { toggle: false });

        document.querySelectorAll(".nav-link").forEach(link => {
            link.addEventListener("click", () => {
                if (menuToggle.classList.contains("show")) {
                    bsCollapse.hide();
                }
            });
        });
    }
});

// ===== MENU IMAGE OPEN =====
function openFoodMenu(restaurant) {
    const overlay = document.getElementById("foodMenuOverlay");
    const img = document.getElementById("foodMenuImg");

    if (!overlay || !img) return;

    const menus = {
        mahakal: "https://img.freepik.com/free-vector/modern-restaurant-menu-fast-food_52683-48982.jpg",
        apna: "https://img.freepik.com/free-vector/modern-restaurant-menu-fast-food_52683-48982.jpg",
        govindham: "https://img.freepik.com/free-vector/modern-restaurant-menu-fast-food_52683-48982.jpg"
    };

    img.src = menus[restaurant];

    overlay.classList.remove("d-none");
    overlay.classList.add("d-flex");

    document.body.style.overflow = "hidden";
}

function closeFoodMenu() {
    const overlay = document.getElementById("foodMenuOverlay");
    overlay.classList.remove("d-flex");
    overlay.classList.add("d-none");
    document.body.style.overflow = "auto";
}
