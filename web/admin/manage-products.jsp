<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.ProductDAO, com.clothshop.model.Product, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Products - ClothShop Admin</title>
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
            <div class="admin-header">
                <h1>Manage Products</h1>
                <a href="add-product.jsp" class="btn-primary">+ Add New Product</a>
            </div>

            <% if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>
            <% if (error != null) { %><div class="alert alert-error"><%= error %></div><% } %>

            <div class="admin-table-container">
                <h2>All Products (<%= products.size() %>)</h2>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Product product : products) { %>
                        <tr>
                            <td>#<%= product.getProductId() %></td>
                            <td><img src="../<%= product.getImageUrl() %>" alt="" style="width:50px;height:50px;object-fit:cover;border-radius:4px;" onerror="this.style.display='none'"></td>
                            <td><%= product.getName() %></td>
                            <td><span style="text-transform:capitalize;"><%= product.getCategory() %></span></td>
                            <td>₹<%= String.format("%.0f", product.getPrice()) %></td>
                            <td><%= product.getStock() %></td>
                            <td style="display:flex;gap:8px;flex-wrap:wrap;">
                                <a href="<%= request.getContextPath() %>/admin/edit-product?id=<%= product.getProductId() %>" class="btn-secondary" style="font-size:0.8rem;padding:5px 10px;">Edit</a>
                                <a href="<%= request.getContextPath() %>/admin/delete-product?id=<%= product.getProductId() %>" class="btn-danger" style="font-size:0.8rem;padding:5px 10px;"
                                   onclick="return confirm('Delete this product?')">Delete</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>


