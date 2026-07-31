<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.OrderDAO, com.clothshop.model.Order, com.clothshop.model.OrderItem, com.clothshop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
        return;
    }
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("manage-orders.jsp");
        return;
    }
    OrderDAO orderDAO = new OrderDAO();
    Order order = orderDAO.getOrderById(Integer.parseInt(idParam));
    if (order == null) {
        response.sendRedirect("manage-orders.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Details - ClothShop Admin</title>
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
            <div class="admin-header">
                <h1>Order #<%= order.getOrderId() %> Details</h1>
                <a href="manage-orders.jsp" class="btn-secondary">← Back to Orders</a>
            </div>

            <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;margin-bottom:20px;">
                <div class="admin-form-container" style="max-width:100%;">
                    <h2>Order Info</h2>
                    <table>
                        <tr><td style="color:#888;padding:8px 0;">Order ID</td><td><strong>#<%= order.getOrderId() %></strong></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">User ID</td><td><%= order.getUserId() %></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">Order Date</td><td><%= order.getOrderDate() %></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">Payment</td><td><%= order.getPaymentMethod() %></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">Status</td><td><span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus() %></span></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">Total</td><td style="color:#e94560;font-weight:bold;font-size:1.1rem;">₹<%= String.format("%.0f", order.getTotalAmount()) %></td></tr>
                        <tr><td style="color:#888;padding:8px 0;">Shipping Address</td><td><%= order.getShippingAddress() %></td></tr>
                    </table>
                </div>

                <div class="admin-form-container" style="max-width:100%;">
                    <h2>Update Status</h2>
                    <form action="<%= request.getContextPath() %>/admin/update-order-status" method="post">
                        <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                        <div class="form-group">
                            <label>Order Status</label>
                            <select name="status">
                                <option value="pending" <%= "pending".equals(order.getStatus()) ? "selected" : "" %>>Pending</option>
                                <option value="processing" <%= "processing".equals(order.getStatus()) ? "selected" : "" %>>Processing</option>
                                <option value="shipped" <%= "shipped".equals(order.getStatus()) ? "selected" : "" %>>Shipped</option>
                                <option value="delivered" <%= "delivered".equals(order.getStatus()) ? "selected" : "" %>>Delivered</option>
                                <option value="cancelled" <%= "cancelled".equals(order.getStatus()) ? "selected" : "" %>>Cancelled</option>
                            </select>
                        </div>
                        <button type="submit" class="btn-primary">Update Status</button>
                    </form>
                </div>
            </div>

            <div class="admin-table-container">
                <h2>Order Items</h2>
                <table>
                    <thead>
                        <tr><th>Product</th><th>Quantity</th><th>Unit Price</th><th>Subtotal</th></tr>
                    </thead>
                    <tbody>
                        <% if (order.getItems() != null) { for (OrderItem item : order.getItems()) { %>
                        <tr>
                            <td><%= item.getProduct() != null ? item.getProduct().getName() : "Product #" + item.getOrderItemId() %></td>
                            <td><%= item.getQuantity() %></td>
                            <td>₹<%= String.format("%.0f", item.getPrice()) %></td>
                            <td>₹<%= String.format("%.0f", item.getSubtotal()) %></td>
                        </tr>
                        <% } } %>
                        <tr style="font-weight:bold;background:#f8f9fa;">
                            <td colspan="3" style="text-align:right;">Total:</td>
                            <td style="color:#e94560;">₹<%= String.format("%.0f", order.getTotalAmount()) %></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>


