document.addEventListener("DOMContentLoaded", function () {

    const hamburger = document.querySelector(".mobile-hamburger");
    const mobileMenu = document.getElementById("mobileMenu");

    if (hamburger && mobileMenu) {

        hamburger.addEventListener("click", function () {
            if (mobileMenu.style.display === "flex") {
                mobileMenu.style.display = "none";
            } else {
                mobileMenu.style.display = "flex";
            }
        });

    } else {
        console.log("Aviso: Elemento .mobile-hamburger ou #mobileMenu não encontrado.");
    }

    const submenuLinks = document.querySelectorAll(".mobile-submenu > a");

    if (submenuLinks.length > 0) {

        submenuLinks.forEach(link => {
            link.addEventListener("click", function (e) {
                const subopcao = this.nextElementSibling;

                // Fecha outros submenus que estiverem abertos
                document.querySelectorAll(".mobile-subopcao").forEach(sub => {
                    if (sub !== subopcao) {
                        sub.style.display = "none";
                    }
                });
                document.querySelectorAll(".mobile-submenu > a").forEach(l => {
                    if (l !== this) {
                        l.classList.remove("active");
                    }
                });

                if (subopcao.style.display === "flex") {
                    subopcao.style.display = "none";
                    this.classList.remove("active");
                } else {
                    subopcao.style.display = "flex";
                    this.classList.add("active");
                }
            });
        });
    } else {
        console.log("Aviso: Nenhum link de .mobile-submenu > a foi encontrado.");
    }

});
