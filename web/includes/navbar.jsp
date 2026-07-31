<%-- Shared Navbar Fragment --%>
<%@ page import="com.clothshop.model.User" %>
<%
    User navUser = (User) session.getAttribute("user");
%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<nav class="navbar">
    <div class="container">
        <div class="logo">
            <div class="logo-icon"><i class="fa-solid fa-shirt"></i></div>
            <h1>Cloth<span>Shop</span></h1>
        </div>
        <ul class="nav-links">
            <li>
                <a href="${pageContext.request.contextPath}/index.jsp" title="Home">
                    <i class="fa-solid fa-house"></i>
                    <span class="nav-label">Home</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/products.jsp" title="Products">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span class="nav-label">Shop</span>
                </a>
            </li>
            <% if (navUser != null) { %>
            <li>
                <a href="${pageContext.request.contextPath}/cart.jsp" title="Cart">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <span class="nav-label">Cart</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/wishlist.jsp" title="Wishlist">
                    <i class="fa-solid fa-heart"></i>
                    <span class="nav-label">Wishlist</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/profile.jsp" title="Profile">
                    <i class="fa-solid fa-circle-user"></i>
                    <span class="nav-label">Profile</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/logout" title="Logout">
                    <i class="fa-solid fa-right-from-bracket"></i>
                    <span class="nav-label">Logout</span>
                </a>
            </li>
            <% } else { %>
            <li>
                <a href="${pageContext.request.contextPath}/login.jsp" title="Login">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    <span class="nav-label">Login</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/register.jsp" title="Register">
                    <i class="fa-solid fa-user-plus"></i>
                    <span class="nav-label">Register</span>
                </a>
            </li>
            <% } %>
        </ul>
    </div>
</nav>


