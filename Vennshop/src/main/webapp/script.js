/*mục đánh giá */
const stars = document.querySelectorAll(".star");
let rating = 0;

stars.forEach(star => {
    star.addEventListener("click", () => {
        rating = star.getAttribute("data-value");

        stars.forEach(s => s.classList.remove("active"));

        for(let i=0;i<rating;i++){
            stars[i].classList.add("active");
        }
    });
});
