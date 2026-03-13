<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Giỏ hàng</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<section class="liquid-box cart">

<h2 class="section-title">🛒 Giỏ hàng của bạn</h2>

<div class="cart-container">

<!-- danh sách sản phẩm -->
<div id="cart-items" class="cart-items"></div>

<!-- tổng tiền -->
<div class="cart-summary">

<h3>Tóm tắt đơn hàng</h3>

<p>Tạm tính: <span id="subtotal">0đ</span></p>
<p>Giảm giá: <span>0đ</span></p>

<hr>

<h2 class="total">Tổng: <span id="totalPrice">0đ</span></h2>

<button class="checkout">Thanh toán</button>

<a href="index.jsp" class="continue">← Tiếp tục mua sắm</a>

</div>

</div>

</section>

<script>

/* format tiền */
function formatMoney(n){
return Number(n).toLocaleString("vi-VN") + "đ";
}

/* cập nhật badge giỏ hàng */
function updateCartCount(){

let cart = JSON.parse(localStorage.getItem("cart")) || [];

let total = 0;

cart.forEach(item=>{
total += item.qty;
});

let badge = document.getElementById("cart-count");

if(badge){
badge.innerText = total;
}

}

/* tính tổng tiền */
function updateTotal(){

let cart = JSON.parse(localStorage.getItem("cart")) || [];

let total = 0;

cart.forEach(item=>{
total += item.price * item.qty;
});

let totalBox = document.getElementById("totalPrice");

if(totalBox){
totalBox.innerText = formatMoney(total);
}

}

/* hiển thị sản phẩm */
function loadCart(){

let cart = JSON.parse(localStorage.getItem("cart")) || [];

let container = document.getElementById("cart-items");

if(!container) return;

let html = "";

cart.forEach((item,index)=>{

	html += `
		<div class="cart-item">

		<img src="\${item.img}" class="cart-img">

		<div class="cart-info">

		<h3>\${item.name}</h3>

		<p class="price">\${formatMoney(item.price)}</p>

		<p class="qty">Số lượng: \${item.qty}</p>

		</div>

		<button class="remove" onclick="removeItem(\${index})">
		Xóa
		</button>

		</div>
		`;

});

container.innerHTML = html;

updateTotal();

}

/* xóa sản phẩm */
function removeItem(index){

let cart = JSON.parse(localStorage.getItem("cart")) || [];

cart.splice(index,1);

localStorage.setItem("cart",JSON.stringify(cart));

loadCart();

updateCartCount();

}

/* load khi mở trang */
document.addEventListener("DOMContentLoaded",function(){

loadCart();
updateCartCount();

});

</script>

</body>
</html>