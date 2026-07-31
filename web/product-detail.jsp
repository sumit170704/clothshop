<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.ProductDAO, com.clothshop.model.Product, com.clothshop.model.User" %>
<%
    String idParam = request.getParameter("id");
    if (idParam == null) { response.sendRedirect("products.jsp"); return; }
    ProductDAO productDAO = new ProductDAO();
    Product product = productDAO.getProductById(Integer.parseInt(idParam));
    if (product == null) { response.sendRedirect("products.jsp"); return; }
    User loggedUser = (User) session.getAttribute("user");
    String[] sizes = product.getSizeArray();
    int maxQty = Math.min(product.getStock(), 10);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= product.getName() %> - ClothShop</title>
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
    <div class="breadcrumb">
        <a href="index.jsp">Home</a><span>›</span>
        <a href="products.jsp">Products</a><span>›</span>
        <a href="products.jsp?category=<%= product.getCategory() %>"><%= product.getCategory().toUpperCase() %></a><span>›</span>
        <%= product.getName() %>
    </div>

    <div class="product-detail">
        <div class="product-detail-image">
            <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>"
                 onerror="this.src='https://via.placeholder.com/500x500?text=No+Image'">
        </div>
        <div class="product-detail-info">
            <span class="category-tag"><%= product.getCategory() %></span>
            <h1><%= product.getName() %></h1>
            <p class="price">₹<%= String.format("%.0f", product.getPrice()) %></p>
            <p class="stock-info">
                <% if (product.getStock() > 0) { %>
                ✅ In Stock (<%= product.getStock() %> available)
                <% } else { %>
                ❌ Out of Stock
                <% } %>
            </p>
            <p class="description"><%= product.getDescription() %></p>

            <% if (product.getStock() > 0) { %>
            <!-- SIZE SELECTOR -->
            <div class="size-selector">
                <label>Select Size:</label>
                <div class="size-options" id="sizeOptions">
                    <% for (int i = 0; i < sizes.length; i++) { %>
                    <button type="button" class="size-option <%= i == 0 ? "selected" : "" %>"
                            onclick="selectSize(this, '<%= sizes[i].trim() %>')">
                        <%= sizes[i].trim() %>
                    </button>
                    <% } %>
                </div>
            </div>

            <!-- ADD TO CART FORM -->
            <form action="add-to-cart" method="post" id="cartForm">
                <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                <input type="hidden" name="size" id="selectedSize" value="<%= sizes[0].trim() %>">

                <div class="quantity-selector">
                    <label>Quantity:</label>
                    <div class="qty-control">
                        <button type="button" class="qty-btn" onclick="changeQty(-1)">−</button>
                        <input type="number" name="quantity" id="qtyInput" class="qty-input"
                               value="1" min="1" max="<%= maxQty %>" readonly>
                        <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
                    </div>
                    <span style="font-size:0.8rem;color:#888;">(Max 10 per order)</span>
                </div>

                <div class="product-detail-actions">
                    <button type="submit" class="btn-primary" style="padding:13px 28px;font-size:1rem;">🛒 Add to Cart</button>
                </div>
            </form>
            <% if (loggedUser != null) { %>
            <form action="add-to-wishlist" method="post" style="margin-top:10px;">
                <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                <button type="submit" class="btn-wishlist" style="padding:12px 22px;font-size:0.95rem;width:100%;">❤️ Add to Wishlist</button>
            </form>
            <% } else { %>
            <a href="login.jsp" class="btn-wishlist" style="padding:12px 22px;font-size:0.95rem;width:100%;display:block;text-align:center;margin-top:10px;">❤️ Add to Wishlist</a>
            <% } %>
            <% } else { %>
            <div class="alert alert-warning" style="margin-top:20px;">⚠️ This product is currently out of stock.</div>
            <% } %>

            <!-- DELIVERY INFO -->
            <div style="background:#f8f9fa;border-radius:10px;padding:15px;margin-top:20px;">
                <div style="display:flex;gap:12px;align-items:center;margin-bottom:8px;">
                    <span style="font-size:1.3rem;">🚚</span>
                    <div><strong style="font-size:0.9rem;">Free Delivery</strong><br><span style="font-size:0.8rem;color:#888;">Estimated delivery in 7 days</span></div>
                </div>
                <div style="display:flex;gap:12px;align-items:center;">
                    <span style="font-size:1.3rem;">↩️</span>
                    <div><strong style="font-size:0.9rem;">Easy Returns</strong><br><span style="font-size:0.8rem;color:#888;">7-day return policy</span></div>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    <div class="container">
        <div class="footer-bottom">
            <span>&copy; 2024 ClothShop. All rights reserved.</span>
        </div>
    </div>
</footer>

<script>
    function selectSize(btn, size) {
        document.querySelectorAll('.size-option').forEach(b => b.classList.remove('selected'));
        btn.classList.add('selected');
        document.getElementById('selectedSize').value = size;
    }
    function changeQty(delta) {
        const input = document.getElementById('qtyInput');
        let val = parseInt(input.value) + delta;
        const max = parseInt(input.max);
        if (val < 1) val = 1;
        if (val > max) val = max;
        input.value = val;
    }
</script>
<script src="js/script.js"></script>
</body>
</html>


