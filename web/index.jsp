<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.ProductDAO, com.clothshop.model.Product, com.clothshop.model.User, java.util.*" %>
<%
    ProductDAO productDAO = new ProductDAO();
    // Mix products from all categories - 3 men, 3 women, 2 kids
    List<Product> menProducts = productDAO.getProductsByCategory("men");
    List<Product> womenProducts = productDAO.getProductsByCategory("women");
    List<Product> kidsProducts = productDAO.getProductsByCategory("kids");
    List<Product> featuredProducts = new java.util.ArrayList<>();
    // Add 3 from each category
    for (int i = 0; i < Math.min(3, menProducts.size()); i++) featuredProducts.add(menProducts.get(i));
    for (int i = 0; i < Math.min(3, womenProducts.size()); i++) featuredProducts.add(womenProducts.get(i));
    for (int i = 0; i < Math.min(2, kidsProducts.size()); i++) featuredProducts.add(kidsProducts.get(i));
    User loggedUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ClothShop - Your Fashion Destination</title>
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
            <% if (loggedUser != null) { %>
            <li><a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i><span class="nav-label">Cart</span></a></li>
            <li><a href="wishlist.jsp"><i class="fa-solid fa-heart"></i><span class="nav-label">Wishlist</span></a></li>
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
            <% } else { %>
            <li><a href="login.jsp"><i class="fa-solid fa-right-to-bracket"></i><span class="nav-label">Login</span></a></li>
            <li><a href="register.jsp"><i class="fa-solid fa-user-plus"></i><span class="nav-label">Register</span></a></li>
            <% } %>
        </ul>
    </div>
</nav>

<!-- HERO SLIDER -->
<div class="hero-slider">
    <div class="slide active" style="background-image:url('https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=1600&q=80');">
        <div class="slide-overlay"></div>
        <div class="slide-content">
            <div class="hero-badge">🔥 New Collection 2024</div>
            <h1>Fashion That <span>Defines</span> You</h1>
            <p>Discover premium clothing for Men, Women & Kids.</p>
            <div class="hero-buttons">
                <a href="products.jsp" class="btn-primary" style="font-size:1rem;padding:13px 30px;">🛍️ Shop Now</a>
                <a href="products.jsp?category=women" class="btn-outline-white" style="font-size:1rem;padding:13px 30px;">Explore Collection</a>
            </div>
        </div>
    </div>
    <div class="slide" style="background-image:url('https://images.unsplash.com/photo-1441984904996-e0b6ba687e04?w=1600');">
        <div class="slide-overlay"></div>
        <div class="slide-content">
            <div class="hero-badge">👔 Men's Collection</div>
            <h1>Style That <span>Speaks</span> For You</h1>
            <p>Premium shirts, jeans, jackets & more for men.</p>
            <div class="hero-buttons">
                <a href="products.jsp?category=men" class="btn-primary" style="font-size:1rem;padding:13px 30px;">Shop Men's</a>
                <a href="products.jsp" class="btn-outline-white" style="font-size:1rem;padding:13px 30px;">View All</a>
            </div>
        </div>
    </div>
    <div class="slide" style="background-image:url('https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=1600&q=80');">
        <div class="slide-overlay"></div>
        <div class="slide-content">
            <div class="hero-badge">👗 Women's Collection</div>
            <h1>Elegance <span>Redefined</span></h1>
            <p>Sarees, dresses, kurtis & more for every occasion.</p>
            <div class="hero-buttons">
                <a href="products.jsp?category=women" class="btn-primary" style="font-size:1rem;padding:13px 30px;">Shop Women's</a>
                <a href="products.jsp" class="btn-outline-white" style="font-size:1rem;padding:13px 30px;">View All</a>
            </div>
        </div>
    </div>
    <div class="slide" style="background-image:url('https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=1600');">
        <div class="slide-overlay"></div>
        <div class="slide-content">
            <div class="hero-badge">🧒 Kids' Collection</div>
            <h1>Cute Outfits For <span>Little</span> Ones</h1>
            <p>Comfortable & adorable clothing for your kids.</p>
            <div class="hero-buttons">
                <a href="products.jsp?category=kids" class="btn-primary" style="font-size:1rem;padding:13px 30px;">Shop Kids'</a>
                <a href="products.jsp" class="btn-outline-white" style="font-size:1rem;padding:13px 30px;">View All</a>
            </div>
        </div>
    </div>
    <div class="slide" style="background-image:url('https://images.unsplash.com/photo-1483985988355-763728e1935b?w=1600');">
        <div class="slide-overlay"></div>
        <div class="slide-content">
            <div class="hero-badge">🎉 Special Offers</div>
            <h1>Big Sale <span>Up to 50%</span> Off</h1>
            <p>Limited time deals on premium fashion. Don't miss out!</p>
            <div class="hero-buttons">
                <a href="products.jsp" class="btn-primary" style="font-size:1rem;padding:13px 30px;">Grab Deals</a>
                <a href="products.jsp" class="btn-outline-white" style="font-size:1rem;padding:13px 30px;">View All</a>
            </div>
        </div>
    </div>

    <button class="slider-arrow slider-prev" onclick="changeSlide(-1)">&#10094;</button>
    <button class="slider-arrow slider-next" onclick="changeSlide(1)">&#10095;</button>

    <div class="slider-dots">
        <span class="dot active" onclick="goToSlide(0)"></span>
        <span class="dot" onclick="goToSlide(1)"></span>
        <span class="dot" onclick="goToSlide(2)"></span>
        <span class="dot" onclick="goToSlide(3)"></span>
        <span class="dot" onclick="goToSlide(4)"></span>
    </div>
</div>

<style>
.hero-slider{position:relative;width:100%;height:92vh;min-height:500px;overflow:hidden;}
.slide{position:absolute;top:0;left:0;width:100%;height:100%;background-size:cover;background-position:center;opacity:0;transition:opacity 0.9s ease-in-out;}
.slide.active{opacity:1;}
.slide-overlay{position:absolute;top:0;left:0;width:100%;height:100%;background:linear-gradient(135deg,rgba(10,10,30,0.78) 0%,rgba(10,10,30,0.4) 60%,rgba(10,10,30,0.15) 100%);}
.slide-content{position:absolute;top:50%;left:50%;transform:translate(-50%,-55%);text-align:center;color:white;width:90%;max-width:720px;z-index:2;}
.slide-content .hero-badge{display:inline-block;background:rgba(233,69,96,0.25);border:1px solid rgba(233,69,96,0.6);color:#ff8fa3;padding:7px 20px;border-radius:25px;font-size:0.82rem;font-weight:700;margin-bottom:18px;letter-spacing:1px;text-transform:uppercase;}
.slide-content h1{font-size:3.2rem;font-weight:800;margin-bottom:14px;line-height:1.2;text-shadow:0 2px 15px rgba(0,0,0,0.4);}
.slide-content h1 span{color:#e94560;}
.slide-content p{font-size:1.1rem;color:rgba(255,255,255,0.85);margin-bottom:30px;}
.hero-buttons{display:flex;gap:15px;justify-content:center;flex-wrap:wrap;}
.slider-arrow{position:absolute;top:50%;transform:translateY(-50%);background:rgba(255,255,255,0.15);backdrop-filter:blur(8px);border:2px solid rgba(255,255,255,0.35);color:white;width:52px;height:52px;border-radius:50%;font-size:1.2rem;cursor:pointer;z-index:10;transition:all 0.3s;display:flex;align-items:center;justify-content:center;}
.slider-arrow:hover{background:rgba(233,69,96,0.85);border-color:#e94560;transform:translateY(-50%) scale(1.1);}
.slider-prev{left:22px;}
.slider-next{right:22px;}
.slider-dots{position:absolute;bottom:20px;left:50%;transform:translateX(-50%);display:flex;gap:10px;z-index:10;}
.dot{width:10px;height:10px;border-radius:50%;background:rgba(255,255,255,0.4);cursor:pointer;transition:all 0.3s;}
.dot.active{background:#e94560;width:28px;border-radius:5px;}
@media(max-width:768px){.hero-slider{height:75vh;}.slide-content h1{font-size:1.9rem;}.slider-arrow{width:40px;height:40px;font-size:1rem;}}
</style>

<div class="container">
    <!-- FEATURES STRIP -->
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:15px;margin:30px 0;">
        <div style="background:white;border-radius:12px;padding:18px;text-align:center;box-shadow:0 2px 10px rgba(0,0,0,0.06);">
            <div style="font-size:1.8rem;margin-bottom:6px;">🚚</div>
            <div style="font-weight:700;font-size:0.9rem;color:#1a1a2e;">Free Delivery</div>
            <div style="font-size:0.78rem;color:#888;">On orders above ₹999</div>
        </div>
        <div style="background:white;border-radius:12px;padding:18px;text-align:center;box-shadow:0 2px 10px rgba(0,0,0,0.06);">
            <div style="font-size:1.8rem;margin-bottom:6px;">↩️</div>
            <div style="font-weight:700;font-size:0.9rem;color:#1a1a2e;">Easy Returns</div>
            <div style="font-size:0.78rem;color:#888;">7-day return policy</div>
        </div>
        <div style="background:white;border-radius:12px;padding:18px;text-align:center;box-shadow:0 2px 10px rgba(0,0,0,0.06);">
            <div style="font-size:1.8rem;margin-bottom:6px;">🔒</div>
            <div style="font-weight:700;font-size:0.9rem;color:#1a1a2e;">Secure Payment</div>
            <div style="font-size:0.78rem;color:#888;">100% safe checkout</div>
        </div>
        <div style="background:white;border-radius:12px;padding:18px;text-align:center;box-shadow:0 2px 10px rgba(0,0,0,0.06);">
            <div style="font-size:1.8rem;margin-bottom:6px;">⭐</div>
            <div style="font-weight:700;font-size:0.9rem;color:#1a1a2e;">Premium Quality</div>
            <div style="font-size:0.78rem;color:#888;">Handpicked products</div>
        </div>
    </div>

    <!-- CATEGORIES -->
    <div class="section-header">
        <h2 class="section-title">Shop by Category</h2>
        <a href="products.jsp" class="btn-secondary" style="font-size:0.85rem;padding:8px 18px;">View All</a>
    </div>
    <div class="categories">
        <div class="category-card">
            <a href="products.jsp?category=men">
                <div class="cat-icon">👔</div>
                <h3>Men's Collection</h3>
                <p>Shirts, Jeans, Jackets & more</p>
                <span class="cat-count">12 Products</span>
            </a>
        </div>
        <div class="category-card">
            <a href="products.jsp?category=women">
                <div class="cat-icon">👗</div>
                <h3>Women's Collection</h3>
                <p>Dresses, Sarees, Kurtis & more</p>
                <span class="cat-count">12 Products</span>
            </a>
        </div>
        <div class="category-card">
            <a href="products.jsp?category=kids">
                <div class="cat-icon">🧒</div>
                <h3>Kids' Collection</h3>
                <p>Frocks, Jeans, Jackets & more</p>
                <span class="cat-count">8 Products</span>
            </a>
        </div>
    </div>

    <!-- FEATURED PRODUCTS -->
    <div class="section-header">
        <h2 class="section-title">Featured Products</h2>
        <a href="products.jsp" class="btn-secondary" style="font-size:0.85rem;padding:8px 18px;">View All</a>
    </div>
    <div class="products-grid">
        <% for (Product product : featuredProducts) { %>
        <div class="product-card">
            <div class="product-image">
                <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>" loading="lazy"
                     onerror="this.src='https://via.placeholder.com/400x300?text=No+Image'">
            </div>
            <div class="product-info">
                <h3><%= product.getName() %></h3>
                <p class="price">₹<%= String.format("%.0f", product.getPrice()) %></p>
                <p class="description"><%= product.getDescription() != null && product.getDescription().length() > 75 ?
                    product.getDescription().substring(0, 75) + "..." : product.getDescription() %></p>
                <div class="product-actions">
                    <a href="product-detail.jsp?id=<%= product.getProductId() %>" class="btn-secondary" style="font-size:0.82rem;padding:8px 14px;">View</a>
                    <% if (loggedUser != null) { %>
                    <form action="add-to-cart" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                        <input type="hidden" name="quantity" value="1">
                        <input type="hidden" name="size" value="M">
                        <button type="submit" class="btn-primary" style="font-size:0.82rem;padding:8px 14px;">🛒 Cart</button>
                    </form>
                    <form action="add-to-wishlist" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="<%= product.getProductId() %>">
                        <button type="submit" class="btn-wishlist" style="padding:8px 10px;font-size:0.9rem;" title="Wishlist">❤️</button>
                    </form>
                    <% } else { %>
                    <a href="login.jsp" class="btn-primary" style="font-size:0.82rem;padding:8px 14px;">🛒 Cart</a>
                    <a href="login.jsp" class="btn-wishlist" style="padding:8px 10px;font-size:0.9rem;display:inline-flex;align-items:center;">❤️</a>
                    <% } %>
                </div>
            </div>
        </div>
        <% } %>
    </div>

    <!-- BANNER -->
    <div style="background:linear-gradient(135deg,#e94560,#c73652);border-radius:16px;padding:40px;text-align:center;margin:20px 0 40px;color:white;">
        <h2 style="font-size:1.8rem;font-weight:800;margin-bottom:10px;">🎉 Special Offer!</h2>
        <p style="font-size:1rem;opacity:0.9;margin-bottom:20px;">Get free delivery on your first order. Use code <strong>FIRST</strong> at checkout.</p>
        <a href="products.jsp" class="btn-outline-white">Shop Now →</a>
    </div>
</div>

<footer>
    <div class="container">
        <div class="footer-grid">
            <div class="footer-brand">
                <h2><i class="fa-solid fa-shirt" style="color:#e94560;margin-right:8px;"></i>ClothShop</h2>
                <p>Your one-stop destination for premium fashion. Quality clothing for Men, Women & Kids delivered to your doorstep.</p>
            </div>
            <div class="footer-col">
                <h4>Quick Links</h4>
                <a href="index.jsp">Home</a>
                <a href="products.jsp">Products</a>
                <a href="products.jsp?category=men">Men</a>
                <a href="products.jsp?category=women">Women</a>
                <a href="products.jsp?category=kids">Kids</a>
            </div>
            <div class="footer-col">
                <h4>Account</h4>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
                <a href="profile.jsp">My Profile</a>
                <a href="profile.jsp?tab=orders">My Orders</a>
                <a href="wishlist.jsp">Wishlist</a>
            </div>
            <div class="footer-col">
                <h4>Support</h4>
                <a href="#">Help Center</a>
                <a href="#">Return Policy</a>
                <a href="#">Size Guide</a>
                <a href="#">Track Order</a>
                <a href="admin/admin-login.jsp">Admin</a>
            </div>
        </div>
        <div class="footer-bottom">
            <span>&copy; 2024 ClothShop. All rights reserved.</span>
            <span>Made with ❤️ for fashion lovers</span>
        </div>
    </div>
</footer>
<script>
// Hero Slider
let currentSlide = 0;
const slides = document.querySelectorAll('.slide');
const dots   = document.querySelectorAll('.dot');
let autoSlide = setInterval(() => changeSlide(1), 4000);

function changeSlide(dir) {
    slides[currentSlide].classList.remove('active');
    dots[currentSlide].classList.remove('active');
    currentSlide = (currentSlide + dir + slides.length) % slides.length;
    slides[currentSlide].classList.add('active');
    dots[currentSlide].classList.add('active');
    resetAuto();
}
function goToSlide(n) {
    slides[currentSlide].classList.remove('active');
    dots[currentSlide].classList.remove('active');
    currentSlide = n;
    slides[currentSlide].classList.add('active');
    dots[currentSlide].classList.add('active');
    resetAuto();
}
function resetAuto() {
    clearInterval(autoSlide);
    autoSlide = setInterval(() => changeSlide(1), 4000);
}
// Touch swipe
let touchStartX = 0;
const sliderEl = document.querySelector('.hero-slider');
if (sliderEl) {
    sliderEl.addEventListener('touchstart', e => touchStartX = e.touches[0].clientX, {passive:true});
    sliderEl.addEventListener('touchend', e => {
        const diff = touchStartX - e.changedTouches[0].clientX;
        if (Math.abs(diff) > 50) changeSlide(diff > 0 ? 1 : -1);
    }, {passive:true});
}
</script>
<script src="js/script.js"></script>
</body>
</html>


