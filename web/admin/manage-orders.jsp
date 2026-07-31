<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.OrderDAO, com.clothshop.model.Order, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    OrderDAO orderDAO = new OrderDAO();
    List<Order> orders = orderDAO.getAllOrders();
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - ClothShop Admin</title>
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
            <a href="manage-orders.jsp" class="active">🛒 Orders</a>
            <a href="manage-users.jsp">👥 Users</a>
            <a href="../index.jsp">🏪 View Store</a>
            <a href="<%= request.getContextPath() %>/admin-logout">🚪 Logout</a>
        </div>

        <div class="admin-content">
            <div class="admin-header"><h1>Manage Orders</h1></div>

            <% if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>
            <% if (error != null) { %><div class="alert alert-error"><%= error %></div><% } %>

            <div class="admin-table-container">
                <h2>All Orders (<%= orders.size() %>)</h2>
                <% if (orders.isEmpty()) { %>
                    <p style="color:#888;padding:20px 0;">No orders found.</p>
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
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Order order : orders) { %>
                        <tr>
                            <td>#<%= order.getOrderId() %></td>
                            <td><%= order.getUserId() %></td>
                            <td>₹<%= String.format("%.0f", order.getTotalAmount()) %></td>
                            <td><%= order.getPaymentMethod() %></td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/update-order-status" method="post" style="display:flex;gap:6px;align-items:center;">
                                    <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                    <select name="status" style="padding:4px 8px;border:1px solid #ddd;border-radius:4px;font-size:0.85rem;">
                                        <option value="pending" <%= "pending".equals(order.getStatus()) ? "selected" : "" %>>Pending</option>
                                        <option value="processing" <%= "processing".equals(order.getStatus()) ? "selected" : "" %>>Processing</option>
                                        <option value="shipped" <%= "shipped".equals(order.getStatus()) ? "selected" : "" %>>Shipped</option>
                                        <option value="delivered" <%= "delivered".equals(order.getStatus()) ? "selected" : "" %>>Delivered</option>
                                        <option value="cancelled" <%= "cancelled".equals(order.getStatus()) ? "selected" : "" %>>Cancelled</option>
                                    </select>
                                    <button type="submit" class="btn-success" style="font-size:0.75rem;padding:4px 8px;">Update</button>
                                </form>
                            </td>
                            <td style="font-size:0.85rem;"><%= order.getOrderDate() %></td>
                            <td><a href="order-details.jsp?id=<%= order.getOrderId() %>" class="btn-secondary" style="font-size:0.8rem;padding:5px 10px;">Details</a></td>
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


