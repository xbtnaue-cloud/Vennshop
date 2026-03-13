<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>

<link rel="stylesheet" href="css/style.css">

<div class="header glass">

<div class="logo">
<img src="images/logo.png" height="45">
</div>
<%
String pageName = request.getRequestURI();
%>
<ul class="menu">
<li><a href="index.jsp" class="<%= pageName.contains("index") ? "active" : "" %>">Trang chủ</a></li>
<li><a href="products.jsp" class="<%= pageName.contains("products") ? "active" : "" %>">Sản phẩm</a></li>
<li><a href="gioithieu.jsp"  class="<%= pageName.contains("gioithieu") ? "active" : "" %>">Giới thiệu</a></li>
    <li><a href="lienhe.jsp"  class="<%= pageName.contains("lienhe") ? "active" : "" %>">Liên hệ</a></li>
</ul>

<div class="right">

<div class="liquid-search">
<input type="text" placeholder="Tìm kiếm sản phẩm">
</div>

<a href="cart.jsp" class="icon-btn cart-icon">🛒
<span id="cart-count">0</span>
</a>

<a href="login.jsp" class="icon-btn">👤</a>

</div>

</div>