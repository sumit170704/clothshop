<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product - ClothShop Admin</title>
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
            <a href="manage-products.jsp">📦 Products</a>
            <a href="add-product.jsp" class="active">➕ Add Product</a>
            <a href="manage-orders.jsp">🛒 Orders</a>
            <a href="manage-users.jsp">👥 Users</a>
            <a href="../index.jsp">🏪 View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">🚪 Logout</a>
        </div>

        <div class="admin-content">
            <div class="admin-header"><h1>Add New Product</h1></div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>

            <div class="admin-form-container">
                <h2>Product Details</h2>
                <form action="<%= request.getContextPath() %>/admin/add-product" method="post">
                    <div class="form-group">
                        <label>Product Name *</label>
                        <input type="text" name="name" placeholder="Enter product name" required>
                    </div>
                    <div class="form-group">
                        <label>Category *</label>
                        <select name="category" required>
                            <option value="">Select category</option>
                            <option value="men">Men</option>
                            <option value="women">Women</option>
                            <option value="kids">Kids</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Price (₹) *</label>
                        <input type="number" name="price" step="0.01" min="0" placeholder="0.00" required>
                    </div>
                    <div class="form-group">
                        <label>Stock Quantity *</label>
                        <input type="number" name="stock" min="0" placeholder="0" required>
                    </div>
                    <div class="form-group">
                        <label>Image URL</label>
                        <input type="text" name="imageUrl" placeholder="e.g. images/shirt1.jpg">
                    </div>
                    <div class="form-group">
                        <label>Sizes (comma separated)</label>
                        <input type="text" name="sizes" placeholder="e.g. S,M,L,XL,XXL or 28,30,32,34">
                    </div>
                    <div class="form-group">
                        <label>Description</label>
                        <textarea name="description" rows="4" placeholder="Enter product description"></textarea>
                    </div>
                    <div style="display:flex;gap:12px;">
                        <button type="submit" class="btn-primary">Add Product</button>
                        <a href="manage-products.jsp" class="btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>


