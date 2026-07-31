<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.OrderDAO, com.clothshop.dao.UserDAO, com.clothshop.model.Order, com.clothshop.model.OrderItem, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    OrderDAO orderDAO = new OrderDAO();
    List<Order> orders = orderDAO.getUserOrders(user.getUserId());
    String tab = request.getParameter("tab");
    if (tab == null) tab = "profile";
    String msg = request.getParameter("msg");
    String err = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - ClothShop</title>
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
            <li><a href="wishlist.jsp"><i class="fa-solid fa-heart"></i><span class="nav-label">Wishlist</span></a></li>
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="profile-container">
        <div class="profile-sidebar">
            <div class="profile-avatar"><%= user.getFullName() != null && !user.getFullName().isEmpty() ? user.getFullName().substring(0,1).toUpperCase() : "U" %></div>
            <h3><%= user.getFullName() != null ? user.getFullName() : user.getUsername() %></h3>
            <p><%= user.getEmail() %></p>
            <nav class="profile-nav">
                <a href="profile.jsp?tab=profile" class="<%= "profile".equals(tab) ? "active" : "" %>">👤 My Profile</a>
                <a href="profile.jsp?tab=orders" class="<%= "orders".equals(tab) ? "active" : "" %>">📦 My Orders (<%= orders.size() %>)</a>
                <a href="profile.jsp?tab=password" class="<%= "password".equals(tab) ? "active" : "" %>">🔑 Change Password</a>
                <a href="wishlist.jsp">❤️ Wishlist</a>
                <a href="logout">🚪 Logout</a>
            </nav>
        </div>

        <div class="profile-content">
            <% if (msg != null) { %><div class="alert alert-success">✅ <%= msg %></div><% } %>
            <% if (err != null) { %><div class="alert alert-error">❌ <%= err %></div><% } %>
            <% if (request.getAttribute("error") != null) { %><div class="alert alert-error">❌ <%= request.getAttribute("error") %></div><% } %>

            <% if ("orders".equals(tab)) { %>
            <h2>My Orders</h2>
            <% if (orders.isEmpty()) { %>
                <div class="empty-state">
                    <div class="empty-icon">📦</div>
                    <p>No orders yet.</p>
                    <a href="products.jsp" class="btn-primary">Start Shopping</a>
                </div>
            <% } else { for (Order order : orders) {
                String[] steps = {"pending","processing","shipped","out_for_delivery","delivered"};
                int currentStep = 0;
                boolean isCancelled = "cancelled".equals(order.getStatus());
                if (!isCancelled) {
                    for (int i=0;i<steps.length;i++) { if (steps[i].equals(order.getStatus())) { currentStep=i; break; } }
                }
            %>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        <div class="order-id">Order #<%= order.getOrderId() %></div>
                        <div class="order-date">Placed on <%= order.getOrderDate() %></div>
                        <% if (order.getDeliveryDate() != null && !isCancelled) { %>
                        <div class="order-delivery">🚚 Expected Delivery: <%= order.getDeliveryDate() %></div>
                        <% } %>
                    </div>
                    <div style="text-align:right;">
                        <span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus().replace("_"," ") %></span>
                        <div class="order-total" style="margin-top:5px;">₹<%= String.format("%.0f", order.getTotalAmount()) %></div>
                    </div>
                </div>

                <!-- ORDER TRACKER -->
                <% if (!isCancelled) { %>
                <div class="order-tracker">
                    <% String[] stepLabels = {"Pending","Processing","Shipped","Out for Delivery","Delivered"};
                       String[] stepIcons = {"📋","⚙️","📦","🚚","✅"};
                       for (int i=0;i<steps.length;i++) { %>
                    <div class="tracker-step">
                        <div class="tracker-dot <%= i < currentStep ? "done" : (i == currentStep ? "active" : "") %>">
                            <%= stepIcons[i] %>
                        </div>
                        <div class="tracker-label <%= i < currentStep ? "done" : (i == currentStep ? "active" : "") %>">
                            <%= stepLabels[i] %>
                        </div>
                    </div>
                    <% if (i < steps.length-1) { %>
                    <div class="tracker-line <%= i < currentStep ? "done" : "" %>"></div>
                    <% } } %>
                </div>
                <% } else { %>
                <div class="alert alert-error" style="margin:10px 0;">
                    ❌ Order Cancelled<% if (order.getCancelReason() != null) { %> — Reason: <%= order.getCancelReason() %><% } %>
                </div>
                <% } %>

                <!-- ORDER ITEMS -->
                <div class="order-items-list">
                    <% if (order.getItems() != null) { for (OrderItem oi : order.getItems()) { %>
                    <div class="order-item-row">
                        <span><%= oi.getProduct() != null ? oi.getProduct().getName() : "Product" %>
                            <% if (oi.getSize() != null) { %><span style="background:#f0f0f0;padding:1px 8px;border-radius:4px;font-size:0.75rem;margin-left:5px;"><%= oi.getSize() %></span><% } %>
                            × <%= oi.getQuantity() %>
                        </span>
                        <span>₹<%= String.format("%.0f", oi.getSubtotal()) %></span>
                    </div>
                    <% } } %>
                </div>

                <div class="order-actions">
                    <% if (order.isCancellable()) { %>
                    <button class="btn-danger" onclick="showCancelModal(<%= order.getOrderId() %>)">❌ Cancel Order</button>
                    <% } %>
                    <span style="font-size:0.82rem;color:#888;align-self:center;">💳 <%= order.getPaymentMethod() %> | 📍 <%= order.getShippingAddress().length() > 40 ? order.getShippingAddress().substring(0,40)+"..." : order.getShippingAddress() %></span>
                </div>
            </div>
            <% } } %>

            <% } else if ("password".equals(tab)) { %>
            <h2>🔑 Change Password</h2>
            <% String pwMsg = request.getParameter("msg"); String pwErr = request.getParameter("error"); %>
            <% if (pwMsg != null) { %><div class="alert alert-success">✅ <%= pwMsg %></div><% } %>
            <% if (pwErr != null) { %><div class="alert alert-error">❌ <%= pwErr %></div><% } %>
            <form action="change-password" method="post" style="max-width:450px;">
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

            <% } else { %>
            <h2>My Profile</h2>
            <form action="update-profile" method="post">
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" value="<%= user.getUsername() %>" disabled style="background:#f5f5f5;cursor:not-allowed;">
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" value="<%= user.getEmail() %>" disabled style="background:#f5f5f5;cursor:not-allowed;">
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" value="<%= user.getFullName() != null ? user.getFullName() : "" %>" placeholder="Enter full name">
                </div>
                <div class="form-group">
                    <label>Phone</label>
                    <input type="tel" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>" placeholder="Enter phone number">
                </div>
                <div class="form-group">
                    <label>Default Address</label>
                    <textarea name="address" placeholder="Enter your address"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                </div>
                <button type="submit" class="btn-primary">💾 Save Changes</button>
            </form>
            <% } %>
        </div>
    </div>
</div>

<!-- CANCEL ORDER MODAL -->
<div class="cancel-modal" id="cancelModal">
    <div class="cancel-modal-box">
        <h3>❌ Cancel Order</h3>
        <p style="color:#666;font-size:0.88rem;margin-bottom:15px;">Please select a reason for cancellation:</p>
        <form action="cancel-order" method="post" id="cancelForm">
            <input type="hidden" name="orderId" id="cancelOrderId">
            <select name="cancelReason" required>
                <option value="">-- Select Reason --</option>
                <option value="Changed my mind">Changed my mind</option>
                <option value="Found better price elsewhere">Found better price elsewhere</option>
                <option value="Ordered by mistake">Ordered by mistake</option>
                <option value="Delivery taking too long">Delivery taking too long</option>
                <option value="Wrong item ordered">Wrong item ordered</option>
                <option value="Other">Other</option>
            </select>
            <div class="modal-actions">
                <button type="button" class="btn-secondary" onclick="hideCancelModal()">Keep Order</button>
                <button type="submit" class="btn-danger">Confirm Cancel</button>
            </div>
        </form>
    </div>
</div>

    <footer>
        <div class="container">
            <div class="footer-bottom"><span>&copy; 2024 ClothShop. All rights reserved.</span></div>
        </div>
    </footer>
    <script>
        function showCancelModal(orderId) {
            document.getElementById('cancelOrderId').value = orderId;
            document.getElementById('cancelModal').classList.add('show');
        }
        function hideCancelModal() {
            document.getElementById('cancelModal').classList.remove('show');
        }
    </script>
    <script src="js/script.js"></script>
</body>
</html>