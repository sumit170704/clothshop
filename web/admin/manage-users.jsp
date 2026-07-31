<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.UserDAO, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    UserDAO userDAO = new UserDAO();
    List<User> users = userDAO.getAllUsers();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - ClothShop Admin</title>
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
            <a href="add-product.jsp">➕ Add Product</a>
            <a href="manage-orders.jsp">🛒 Orders</a>
            <a href="manage-users.jsp" class="active">👥 Users</a>
            <a href="../index.jsp">🏪 View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">🚪 Logout</a>
        </div>

        <div class="admin-content">
            <div class="admin-header"><h1>Manage Users</h1></div>

            <div class="admin-table-container">
                <h2>Registered Users (<%= users.size() %>)</h2>
                <% if (users.isEmpty()) { %>
                    <p style="color:#888;padding:20px 0;">No users registered yet.</p>
                <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Username</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (User u : users) { %>
                        <tr>
                            <td>#<%= u.getUserId() %></td>
                            <td><%= u.getUsername() %></td>
                            <td><%= u.getFullName() != null ? u.getFullName() : "-" %></td>
                            <td><%= u.getEmail() %></td>
                            <td><%= u.getPhone() != null ? u.getPhone() : "-" %></td>
                            <td><span class="status-badge status-<%= u.getRole() %>"><%= u.getRole() %></span></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>


