<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String step = (String) request.getAttribute("step");
    if (step == null) step = "email";
    String email = (String) request.getAttribute("email");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - ClothShop</title>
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
            <li><a href="login.jsp"><i class="fa-solid fa-right-to-bracket"></i><span class="nav-label">Login</span></a></li>
        </ul>
    </div>
</nav>

<div style="flex:1;display:flex;align-items:center;justify-content:center;padding:30px 20px;">
    <div class="form-container" style="margin:0;width:100%;">

        <% if ("email".equals(step)) { %>
        <!-- STEP 1: Enter Email -->
        <div style="text-align:center;margin-bottom:25px;">
            <div style="font-size:3rem;margin-bottom:10px;">🔐</div>
            <h2>Forgot Password?</h2>
            <p class="subtitle">Enter your registered email to reset password</p>
        </div>
        <% if (error != null) { %>
            <div class="alert alert-error">❌ <%= error %></div>
        <% } %>
        <form action="forgot-password" method="post">
            <input type="hidden" name="step" value="verify">
            <div class="form-group">
                <label><i class="fa-solid fa-envelope"></i> Registered Email</label>
                <input type="email" name="email" placeholder="Enter your email address" required autofocus>
            </div>
            <button type="submit" class="btn-primary" style="width:100%;justify-content:center;padding:13px;">
                <i class="fa-solid fa-arrow-right"></i> Continue
            </button>
        </form>

        <% } else if ("reset".equals(step)) { %>
        <!-- STEP 2: Set New Password -->
        <div style="text-align:center;margin-bottom:25px;">
            <div style="font-size:3rem;margin-bottom:10px;">🔑</div>
            <h2>Set New Password</h2>
            <p class="subtitle">Create a strong new password for <strong><%= email %></strong></p>
        </div>
        <% if (error != null) { %>
            <div class="alert alert-error">❌ <%= error %></div>
        <% } %>
        <form action="forgot-password" method="post">
            <input type="hidden" name="step" value="reset">
            <div class="form-group">
                <label><i class="fa-solid fa-lock"></i> New Password</label>
                <input type="password" name="newPassword" placeholder="Min 6 characters" required minlength="6">
            </div>
            <div class="form-group">
                <label><i class="fa-solid fa-lock"></i> Confirm New Password</label>
                <input type="password" name="confirmPassword" placeholder="Re-enter new password" required minlength="6">
            </div>
            <button type="submit" class="btn-primary" style="width:100%;justify-content:center;padding:13px;">
                <i class="fa-solid fa-check"></i> Reset Password
            </button>
        </form>
        <% } %>

        <div class="form-link" style="margin-top:18px;">
            Remember password? <a href="login.jsp">Login here</a>
        </div>
    </div>
</div>
</body>
</html>
