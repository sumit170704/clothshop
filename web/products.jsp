<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.ProductDAO, com.clothshop.model.Product, com.clothshop.model.User, java.util.*" %>
<%
    String category = request.getParameter("category");
    String search = request.getParameter("search");
    ProductDAO productDAO = new ProductDAO();
    List<Product> products;
    if (search != null && !search.trim().isEmpty()) {
        products = productDAO.searchProducts(search.trim());
    } else if (category != null && !category.isEmpty()) {
        products = productDAO.getProductsByCategory(category);
    } else {
        products = productDAO.getAllProducts();
    }
    User loggedUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - ClothShop</title>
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
            <% if (loggedUser != null) { %>
            <li><a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i><span class="nav-label">Cart</span></a></li>
            <li><a href="wishlist.jsp"><i class="fa-solid fa-heart"></i><span class="nav-label">Wishlist</span></a></li>
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
            <% } else { %>
            <li><a href="login.jsp"><i class="fa-solid fa-right-to-bracket"></i><span class="nav-label">Login</span></a></li>
            <li><a href="register.jsp"><i class="fa-solid fa-user-plus"></i><span class="nav-label">Register</span></a></li>
            <% } %>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="page-header">
        <h1>All Products</h1>
        <p>Discover our latest collection of premium clothing</p>
    </div>

    <!-- Search -->
    <div class="search-bar">
        <form action="products.jsp" method="get" style="display:flex;gap:10px;width:100%;">
            <input type="text" name="search" value="<%= search != null ? search : "" %>" placeholder="🔍 Search products...">
            <button type="submit" class="btn-primary">Search</button>
            <% if (search != null && !search.isEmpty()) { %>
            <a href="products.jsp" class="btn-secondary">Clear</a>
            <% } %>
        </form>
    </div>

    <!-- Filters -->
    <div class="filter-section">
        <h2>Filter by Category</h2>
        <div class="filter-buttons">
            <a href="products.jsp" class="filter-btn <%= (category == null && (search == null || search.isEmpty())) ? "active" : "" %>">All (<%= productDAO.getAllProducts().size() %>)</a>
            <a href="products.jsp?category=men" class="filter-btn <%= "men".equals(category) ? "active" : "" %>">👔 Men</a>
            <a href="products.jsp?category=women" class="filter-btn <%= "women".equals(category) ? "active" : "" %>">👗 Women</a>
            <a href="products.jsp?category=kids" class="filter-btn <%= "kids".equals(category) ? "active" : "" %>">🧒 Kids</a>
        </div>
    </div>

    <% if (search != null && !search.isEmpty()) { %>
    <p style="color:#888;margin-bottom:15px;font-size:0.9rem;">Search results for "<strong><%= search %></strong>" — <strong><%= products.size() %></strong> found</p>
    <% } %>

    <div class="products-grid">
        <% if (products.isEmpty()) { %>
        <div class="no-products">
            <div style="font-size:3rem;margin-bottom:10px;">😕</div>
            <p>No products found.</p>
            <a href="products.jsp" class="btn-primary" style="margin-top:15px;">View All Products</a>
        </div>
        <% } else { for (Product product : products) { %>
        <div class="product-card">
            <div class="product-image">
                <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>" loading="lazy"
                     onerror="this.src='https://via.placeholder.com/400x300?text=No+Image'">
            </div>
            <div class="product-info">
                <h3><%= product.getName() %></h3>
                <p class="price">₹<%= String.format("%.0f", product.getPrice()) %></p>
                <% if (product.getSizes() != null) { %>
                <div class="product-sizes">
                    <% String[] sz = product.getSizeArray(); int shown = Math.min(sz.length, 4); for (int i=0;i<shown;i++) { %>
                    <span class="size-tag"><%= sz[i].trim() %></span>
                    <% } if (sz.length > 4) { %><span class="size-tag">+<%= sz.length-4 %></span><% } %>
                </div>
                <% } %>
                <p class="description"><%= product.getDescription() != null && product.getDescription().length() > 70 ?
                    product.getDescription().substring(0, 70) + "..." : product.getDescription() %></p>
                <div class="product-actions">
                    <a href="product-detail.jsp?id=<%= product.getProductId() %>" class="btn-secondary" style="font-size:0.8rem;padding:7px 12px;">View</a>
                    <% if (loggedUser != null) { %>
                    <form action="add-to-cart" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                        <input type="hidden" name="quantity" value="1">
                        <input type="hidden" name="size" value="M">
                        <button type="submit" class="btn-primary" style="font-size:0.8rem;padding:7px 12px;" title="Add to Cart">🛒</button>
                    </form>
                    <form action="add-to-wishlist" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                        <button type="submit" class="btn-wishlist" style="padding:7px 10px;font-size:0.9rem;" title="Add to Wishlist">❤️</button>
                    </form>
                    <% } else { %>
                    <a href="login.jsp" class="btn-primary" style="font-size:0.8rem;padding:7px 12px;" title="Login to add to cart">🛒</a>
                    <a href="login.jsp" class="btn-wishlist" style="padding:7px 10px;font-size:0.9rem;display:inline-flex;align-items:center;" title="Login to wishlist">❤️</a>
                    <% } %>
                </div>
            </div>
        </div>
        <% } } %>
    </div>
</div>

<footer>
    <div class="container">
        <div class="footer-bottom">
            <span>&copy; 2024 ClothShop. All rights reserved.</span>
        </div>
    </div>
</footer>
<script src="js/script.js"></script>
</body>
</html>


