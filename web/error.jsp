<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - ClothShop</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="container">
            <div class="logo"><h1>ClothShop</h1></div>
            <ul class="nav-links">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="products.jsp">Products</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="order-success" style="margin-top:60px;">
            <div class="checkmark">⚠️</div>
            <h2 style="color:#e94560;">Oops! Something went wrong</h2>
            <p>We encountered an error processing your request.</p>
            <% if (request.getAttribute("javax.servlet.error.message") != null) { %>
                <p style="color:#888;font-size:0.9rem;margin-top:10px;"><%= request.getAttribute("javax.servlet.error.message") %></p>
            <% } %>
            <div style="margin-top:25px;display:flex;gap:15px;justify-content:center;">
                <a href="javascript:history.back()" class="btn-secondary">Go Back</a>
                <a href="index.jsp" class="btn-primary">Go Home</a>
            </div>
        </div>
    </div>

    <footer><div class="container"><p>&copy; 2024 ClothShop. All rights reserved.</p></div></footer>
</body>
</html>


