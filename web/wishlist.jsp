<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.WishlistDAO, com.clothshop.model.WishlistItem, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    WishlistDAO wishlistDAO = new WishlistDAO();
    List<WishlistItem> wishlistItems = wishlistDAO.getWishlistItems(user.getUserId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Wishlist - ClothShop</title>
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
    <div class="page-header"><h1>❤️ My Wishlist (<%= wishlistItems.size() %>)</h1></div>

    <% if (wishlistItems.isEmpty()) { %>
    <div class="empty-state">
        <div class="empty-icon">❤️</div>
        <p>Your wishlist is empty.</p>
        <a href="products.jsp" class="btn-primary">Explore Products</a>
    </div>
    <% } else { %>
    <div class="wishlist-grid">
        <% for (WishlistItem item : wishlistItems) { %>
        <div class="wishlist-card">
            <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>"
                 onerror="this.src='https://via.placeholder.com/300x200?text=No+Image'">
            <div class="wishlist-card-info">
                <h4><%= item.getProduct().getName() %></h4>
                <p class="price">₹<%= String.format("%.0f", item.getProduct().getPrice()) %></p>
                <div class="wishlist-card-actions">
                    <form action="add-to-cart" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="<%= item.getProduct().getProductId() %>">
                        <input type="hidden" name="quantity" value="1">
                        <input type="hidden" name="size" value="M">
                        <button type="submit" class="btn-primary" style="font-size:0.78rem;padding:7px 12px;">🛒 Add to Cart</button>
                    </form>
                    <a href="remove-from-wishlist?wishlistId=<%= item.getWishlistId() %>" class="btn-danger"
                       style="font-size:0.78rem;padding:7px 10px;"
                       onclick="return confirm('Remove from wishlist?')">🗑️</a>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</div>

<footer><div class="container"><div class="footer-bottom"><span>&copy; 2024 ClothShop. All rights reserved.</span></div></div></footer>
<script src="js/script.js"></script>
</body>
</html>


