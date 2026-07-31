<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user != null && "admin".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - ClothShop</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body style="background:#1a1a2e;">
    <div class="form-container" style="margin-top:80px;">
        <h2 style="color:#e94560;">🔐 Admin Panel</h2>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= request.getAttribute("error") %></div>
        <% } %>
        <form action="<%= request.getContextPath() %>/admin-login" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Admin username" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Admin password" required>
            </div>
            <button type="submit" class="btn-primary">Login to Admin</button>
        </form>
        <div class="form-link"><a href="../login.jsp">← Back to Store</a></div>
    </div>
</body>
</html>


