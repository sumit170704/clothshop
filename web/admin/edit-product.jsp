<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.model.Product, com.clothshop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    Product product = (Product) request.getAttribute("product");
    if (product == null) {
        response.sendRedirect("manage-products.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product - ClothShop Admin</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="admin-navbar">
        <span class="brand">ClothShop Admin</span>
        <div style="display:flex;gap:20px;">
            <a href="../index.jsp">View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">Logout</a>
        </div>
    </div>

    <div class="admin-layout">
        <div class="admin-sidebar">
            <div class="sidebar-brand">📊 Dashboard</div>
            <a href="admin-dashboard.jsp">🏠 Dashboard</a>
            <a href="manage-products.jsp" class="active">📦 Products</a>
            <a href="add-product.jsp">➕ Add Product</a>
            <a href="manage-orders.jsp">🛒 Orders</a>
            <a href="manage-users.jsp">👥 Users</a>
            <a href="../index.jsp">🏪 View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">🚪 Logout</a>
        </div>

        <div class="admin-content">
            <div class="admin-header"><h1>Edit Product</h1></div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>

            <div class="admin-form-container">
                <h2>Edit: <%= product.getName() %></h2>
                <form action="<%= request.getContextPath() %>/admin/edit-product" method="post">
                    <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                    <div class="form-group">
                        <label>Product Name *</label>
                        <input type="text" name="name" value="<%= product.getName() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Category *</label>
                        <select name="category" required>
                            <option value="men" <%= "men".equals(product.getCategory()) ? "selected" : "" %>>Men</option>
                            <option value="women" <%= "women".equals(product.getCategory()) ? "selected" : "" %>>Women</option>
                            <option value="kids" <%= "kids".equals(product.getCategory()) ? "selected" : "" %>>Kids</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Price (₹) *</label>
                        <input type="number" name="price" step="0.01" min="0" value="<%= product.getPrice() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Stock Quantity *</label>
                        <input type="number" name="stock" min="0" value="<%= product.getStock() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Image URL</label>
                        <input type="text" name="imageUrl" value="<%= product.getImageUrl() != null ? product.getImageUrl() : "" %>">
                    </div>
                    <div class="form-group">
                        <label>Sizes (comma separated)</label>
                        <input type="text" name="sizes" value="<%= product.getSizes() != null ? product.getSizes() : "" %>" placeholder="e.g. S,M,L,XL,XXL">
                    </div>
                    <div class="form-group">
                        <label>Description</label>
                        <textarea name="description" rows="4"><%= product.getDescription() != null ? product.getDescription() : "" %></textarea>
                    </div>
                    <div style="display:flex;gap:12px;">
                        <button type="submit" class="btn-primary">Update Product</button>
                        <a href="manage-products.jsp" class="btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>


