<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") != null) { response.sendRedirect("index.jsp"); return; }
    String registered = request.getParameter("registered");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - ClothShop</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body style="background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460);min-height:100vh;display:flex;flex-direction:column;">
<nav class="navbar">
    <div class="container">
        <div class="logo">
            <div class="logo-icon"><i class="fa-solid fa-shirt"></i></div>
            <h1>Cloth<span>Shop</span></h1>
        </div>
        <ul class="nav-links">
            <li><a href="index.jsp"><i class="fa-solid fa-house"></i><span class="nav-label">Home</span></a></li>
            <li><a href="products.jsp"><i class="fa-solid fa-bag-shopping"></i><span class="nav-label">Shop</span></a></li>
            <li><a href="login.jsp"><i class="fa-solid fa-right-to-bracket"></i><span class="nav-label">Login</span></a></li>
            <li><a href="register.jsp"><i class="fa-solid fa-user-plus"></i><span class="nav-label">Register</span></a></li>
        </ul>
    </div>
</nav>

<div style="flex:1;display:flex;align-items:center;justify-content:center;padding:30px 20px;">
    <div class="form-container" style="margin:0;width:100%;">
        <div style="text-align:center;margin-bottom:25px;">
            <div style="font-size:3rem;margin-bottom:10px;">👗</div>
            <h2>Welcome Back!</h2>
            <p class="subtitle">Login to your ClothShop account</p>
        </div>
        <% if ("true".equals(registered)) { %>
            <div class="alert alert-success">✅ Registration successful! Please login.</div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">❌ <%= request.getAttribute("error") %></div>
        <% } %>
        <form action="login" method="post">
            <div class="form-group">
                <label>Username or Email</label>
                <input type="text" name="username" placeholder="Enter username or email" required autofocus>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn-primary">🔑 Login</button>
        </form>
        <div class="form-link" style="margin-top:18px;">Don't have an account? <a href="register.jsp">Register here</a></div>
        <div class="form-link" style="margin-top:8px;"><a href="forgot-password">🔐 Forgot Password?</a></div>
        <div class="form-divider">or</div>
        <div class="form-link"><a href="admin/admin-login.jsp">🔐 Admin Login</a></div>
    </div>
</div>
</body>
</html>


