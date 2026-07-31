<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.*, com.clothshop.model.*, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    ProductDAO productDAO = new ProductDAO();
    UserDAO userDAO = new UserDAO();
    OrderDAO orderDAO = new OrderDAO();
    List<Product> products = productDAO.getAllProducts();
    List<User> users = userDAO.getAllUsers();
    List<Order> orders = orderDAO.getAllOrders();
    double totalRevenue = 0;
    for (Order o : orders) totalRevenue += o.getTotalAmount();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - ClothShop</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="admin-navbar">
        <span class="brand">ClothShop Admin</span>
        <div style="display:flex;gap:20px;align-items:center;">
            <span style="color:#ccc;font-size:0.9rem;">Welcome, <%= user.getUsername() %></span>
            <a href="../index.jsp">View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">Logout</a>
        </div>
    </div>

    <div class="admin-layout">
        <div class="admin-sidebar">
            <div class="sidebar-brand">📊 Dashboard</div>
            <a href="admin-dashboard.jsp" class="active">🏠 Dashboard</a>
            <a href="manage-products.jsp">📦 Products</a>
            <a href="add-product.jsp">➕ Add Product</a>
            <a href="manage-orders.jsp">🛒 Orders</a>
            <a href="manage-users.jsp">👥 Users</a>
            <a href="admin-dashboard.jsp?tab=password">🔑 Change Password</a>
            <a href="../index.jsp">🏪 View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">🚪 Logout</a>
        </div>

        <div class="admin-content">
            <%
                String adminTab = request.getParameter("tab");
                String adminMsg = request.getParameter("msg");
                String adminErr = request.getParameter("error");
            %>
            <% if ("password".equals(adminTab)) { %>
            <div class="admin-header"><h1>🔑 Change Password</h1></div>
            <% if (adminMsg != null) { %><div class="alert alert-success" style="max-width:500px;">✅ <%= adminMsg %></div><% } %>
            <% if (adminErr != null) { %><div class="alert alert-error" style="max-width:500px;">❌ <%= adminErr %></div><% } %>
            <div class="admin-form-container">
                <h2>Update Admin Password</h2>
                <form action="<%= request.getContextPath() %>/admin/change-password" method="post">
                    <div class="form-group">
                        <label>Current Password</label>
                        <input type="password" name="currentPassword" placeholder="Enter current password" required>
                    </div>
                    <div class="form-group">
                        <label>New Password</label>
                        <input type="password" name="newPassword" placeholder="Min 6 characters" required minlength="6">
                    </div>
                    <div class="form-group">
                        <label>Confirm New Password</label>
                        <input type="password" name="confirmPassword" placeholder="Re-enter new password" required minlength="6">
                    </div>
                    <button type="submit" class="btn-primary">🔑 Update Password</button>
                </form>
            </div>
            <% } else { %>
            <div class="admin-header">
                <h1>Dashboard Overview</h1>
            </div>

            <div class="stats-grid">
                <div class="stat-card">
                    <h3>Total Products</h3>
                    <div class="stat-value"><%= products.size() %></div>
                </div>
                <div class="stat-card" style="border-left-color:#28a745;">
                    <h3>Total Orders</h3>
                    <div class="stat-value"><%= orders.size() %></div>
                </div>
                <div class="stat-card" style="border-left-color:#007bff;">
                    <h3>Total Users</h3>
                    <div class="stat-value"><%= users.size() %></div>
                </div>
                <div class="stat-card" style="border-left-color:#ffc107;">
                    <h3>Total Revenue</h3>
                    <div class="stat-value" style="font-size:1.5rem;">₹<%= String.format("%.0f", totalRevenue) %></div>
                </div>
            </div>

            <div class="admin-table-container">
                <h2>Recent Orders</h2>
                <% if (orders.isEmpty()) { %>
                    <p style="color:#888;padding:20px 0;">No orders yet.</p>
                <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>User ID</th>
                            <th>Amount</th>
                            <th>Payment</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% int count = 0; for (Order order : orders) { if (count++ >= 10) break; %>
                        <tr>
                            <td>#<%= order.getOrderId() %></td>
                            <td><%= order.getUserId() %></td>
                            <td>₹<%= String.format("%.0f", order.getTotalAmount()) %></td>
                            <td><%= order.getPaymentMethod() %></td>
                            <td><span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus() %></span></td>
                            <td><%= order.getOrderDate() %></td>
                            <td><a href="order-details.jsp?id=<%= order.getOrderId() %>" class="btn-secondary" style="font-size:0.8rem;padding:5px 10px;">View</a></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } %>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>


