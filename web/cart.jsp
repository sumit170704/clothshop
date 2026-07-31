<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.CartDAO, com.clothshop.model.CartItem, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    CartDAO cartDAO = new CartDAO();
    List<CartItem> cartItems = cartDAO.getCartItems(user.getUserId());
    double total = cartDAO.getCartTotal(user.getUserId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Cart - ClothShop</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
<nav class="navbar">
    <div class="container">
        <div class="logo">
            <div class="logo-icon"><i class="fa-solid fa-shirt"></i></div>
            <h1>Cloth<span>Shop</span></h1>
        </div>
        <ul class="nav-links">
            <li><a href="index.jsp"><i class="fa-solid fa-house"></i><span class="nav-label">Home</span></a></li>
            <li><a href="products.jsp"><i class="fa-solid fa-bag-shopping"></i><span class="nav-label">Shop</span></a></li>
            <li><a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i><span class="nav-label">Cart</span></a></li>
            <li><a href="wishlist.jsp"><i class="fa-solid fa-heart"></i><span class="nav-label">Wishlist</span></a></li>
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="page-header"><h1>🛒 Shopping Cart</h1></div>

    <% if (cartItems.isEmpty()) { %>
    <div class="empty-state">
        <div class="empty-icon">🛒</div>
        <p>Your cart is empty.</p>
        <a href="products.jsp" class="btn-primary">Continue Shopping</a>
    </div>
    <% } else { %>
    <div class="cart-container">
        <div class="cart-items">
            <h2>Cart Items (<%= cartItems.size() %>)</h2>
            <% for (CartItem item : cartItems) { %>
            <div class="cart-item">
                <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>"
                     onerror="this.src='https://via.placeholder.com/90x90?text=No+Image'">
                <div class="cart-item-info">
                    <h4><%= item.getProduct().getName() %></h4>
                    <p class="price">₹<%= String.format("%.0f", item.getProduct().getPrice()) %></p>
                    <% if (item.getSize() != null) { %><span class="size-tag-cart">Size: <%= item.getSize() %></span><% } %>
                    <p class="subtotal">Subtotal: ₹<%= String.format("%.0f", item.getSubtotal()) %></p>
                </div>
                <div class="cart-item-qty">
                    <form action="update-cart" method="post">
                        <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                        <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= Math.min(item.getProduct().getStock(), 10) %>">
                        <button type="submit">Update</button>
                    </form>
                </div>
                <a href="remove-from-cart?cartId=<%= item.getCartId() %>" class="btn-danger"
                   onclick="return confirm('Remove this item?')">🗑️</a>
            </div>
            <% } %>
        </div>

        <div class="cart-summary">
            <h3>Order Summary</h3>
            <div class="summary-row"><span>Items (<%= cartItems.size() %>)</span><span>₹<%= String.format("%.0f", total) %></span></div>
            <div class="summary-row"><span>Delivery</span><span style="color:#28a745;">FREE</span></div>
            <div class="summary-row"><span>Estimated Delivery</span><span>7 Days</span></div>
            <div class="summary-row total"><span>Total</span><span>₹<%= String.format("%.0f", total) %></span></div>

                <a href="checkout.jsp" class="btn-primary" style="width:100%;justify-content:center;padding:13px;font-size:1rem;display:flex;margin-top:15px;">
                    <i class="fa-solid fa-lock" style="margin-right:6px;"></i> Proceed to Checkout
                </a>
                <a href="products.jsp" class="btn-secondary" style="display:flex;justify-content:center;margin-top:10px;">← Continue Shopping</a>
        </div>
    </div>
    <% } %>
</div>

<footer><div class="container"><div class="footer-bottom"><span>&copy; 2024 ClothShop. All rights reserved.</span></div></div></footer>
<script src="js/script.js"></script>
</body>
</html>


