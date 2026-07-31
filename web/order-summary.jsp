<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.OrderDAO, com.clothshop.model.Order, com.clothshop.model.OrderItem, com.clothshop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    String orderIdParam = request.getParameter("orderId");
    if (orderIdParam == null) { response.sendRedirect("index.jsp"); return; }
    OrderDAO orderDAO = new OrderDAO();
    Order order = orderDAO.getOrderById(Integer.parseInt(orderIdParam));
    if (order == null || order.getUserId() != user.getUserId()) { response.sendRedirect("index.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed - ClothShop</title>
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
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="order-success">
        <div class="checkmark">🎉</div>
        <h2>Order Placed Successfully!</h2>
        <p>Thank you, <strong><%= user.getFullName() != null ? user.getFullName() : user.getUsername() %></strong>!</p>
        <p style="color:#888;">Your order has been confirmed and is being processed.</p>

        <div class="delivery-info-box">
            <span class="icon">🚚</span>
            <div>
                <p>Estimated Delivery by <strong><%= order.getDeliveryDate() %></strong></p>
                <p style="font-size:0.8rem;font-weight:400;margin-top:2px;">Free delivery within 7 working days</p>
            </div>
        </div>

        <div class="order-details-box">
            <div class="detail-row"><span>Order ID</span><span><strong>#<%= order.getOrderId() %></strong></span></div>
            <div class="detail-row"><span>Order Date</span><span><%= order.getOrderDate() %></span></div>
            <div class="detail-row"><span>Payment Method</span><span><%= order.getPaymentMethod() %></span></div>
            <div class="detail-row"><span>Shipping Address</span><span><%= order.getShippingAddress() %></span></div>
            <div class="detail-row"><span>Status</span><span><span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus() %></span></span></div>

            <% if (order.getItems() != null && !order.getItems().isEmpty()) { %>
            <div style="margin-top:12px;font-weight:700;font-size:0.9rem;color:#333;">Items Ordered:</div>
            <% for (OrderItem item : order.getItems()) { %>
            <div class="detail-row">
                <span><%= item.getProduct() != null ? item.getProduct().getName() : "Product" %>
                    <% if (item.getSize() != null) { %>(Size: <%= item.getSize() %>)<% } %>
                    × <%= item.getQuantity() %>
                </span>
                <span>₹<%= String.format("%.0f", item.getSubtotal()) %></span>
            </div>
            <% } } %>

            <div class="detail-row" style="font-weight:700;font-size:1.05rem;margin-top:5px;">
                <span>Total Amount</span>
                <span style="color:#e94560;">₹<%= String.format("%.0f", order.getTotalAmount()) %></span>
            </div>
        </div>

        <div style="display:flex;gap:15px;justify-content:center;flex-wrap:wrap;">
            <a href="profile.jsp?tab=orders" class="btn-secondary">📦 Track Order</a>
            <a href="products.jsp" class="btn-primary">🛍️ Continue Shopping</a>
        </div>
    </div>
</div>

<footer><div class="container"><div class="footer-bottom"><span>&copy; 2024 ClothShop. All rights reserved.</span></div></div></footer>
<script src="js/script.js"></script>
</body>
</html>


