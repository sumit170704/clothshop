<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") != null) { response.sendRedirect("index.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - ClothShop</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body style="background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460);min-height:100vh;">
<nav class="navbar">
    <div class="container">
        <div class="logo">
            <div class="logo-icon"><i class="fa-solid fa-shirt"></i></div>
            <h1>Cloth<span>Shop</span></h1>
        </div>
        <ul class="nav-links">
            <li><a href="index.jsp"><i class="fa-solid fa-house"></i><span class="nav-label">Home</span></a></li>
            <li><a href="login.jsp"><i class="fa-solid fa-right-to-bracket"></i><span class="nav-label">Login</span></a></li>
            <li><a href="register.jsp"><i class="fa-solid fa-user-plus"></i><span class="nav-label">Register</span></a></li>
        </ul>
    </div>
</nav>

<div style="display:flex;align-items:center;justify-content:center;padding:30px 20px;">
    <div class="form-container" style="margin:0;max-width:550px;width:100%;">
        <div style="text-align:center;margin-bottom:25px;">
            <div style="font-size:3rem;margin-bottom:10px;">📝</div>
            <h2>Create Account</h2>
            <p class="subtitle">Join ClothShop and start shopping!</p>
        </div>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">❌ <%= request.getAttribute("error") %></div>
        <% } %>
        <form action="register" method="post">
            <div class="form-group">
                <label>Full Name *</label>
                <input type="text" name="fullName" placeholder="Enter your full name" required>
            </div>
            <div class="form-group">
                <label>Username *</label>
                <input type="text" name="username" placeholder="Choose a username" required>
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>
            <div class="form-group">
                <label>Password *</label>
                <input type="password" name="password" placeholder="Create a password (min 6 chars)" required minlength="6">
            </div>
            <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="phone" placeholder="Enter phone number">
            </div>
            <div class="form-group">
                <label>Address</label>
                <textarea name="address" placeholder="Enter your delivery address"></textarea>
            </div>
            <button type="submit" class="btn-primary">🚀 Create Account</button>
        </form>
        <div class="form-link" style="margin-top:18px;">Already have an account? <a href="login.jsp">Login here</a></div>
    </div>
</div>
</body>
</html>


