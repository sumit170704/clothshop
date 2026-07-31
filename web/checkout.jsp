<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.clothshop.dao.CartDAO, com.clothshop.model.CartItem, com.clothshop.model.User, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    CartDAO cartDAO = new CartDAO();
    List<CartItem> cartItems = cartDAO.getCartItems(user.getUserId());
    if (cartItems.isEmpty()) { response.sendRedirect("cart.jsp"); return; }
    double total = cartDAO.getCartTotal(user.getUserId());
    double deliveryCharge = total >= 999 ? 0 : 49;
    double finalTotal = total + deliveryCharge;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - ClothShop</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        .checkout-wrapper { display: grid; grid-template-columns: 1.4fr 1fr; gap: 25px; margin: 25px 0; }
        .checkout-left { display: flex; flex-direction: column; gap: 20px; }
        .checkout-card { background: white; border-radius: 14px; padding: 25px; box-shadow: 0 2px 12px rgba(0,0,0,0.07); }
        .checkout-card h3 { font-size: 1rem; font-weight: 700; color: #1a1a2e; margin-bottom: 18px; display: flex; align-items: center; gap: 8px; padding-bottom: 12px; border-bottom: 2px solid #f5f5f5; }
        .checkout-card h3 .step-num { width: 26px; height: 26px; background: #e94560; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 0.78rem; font-weight: 800; flex-shrink: 0; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; font-size: 0.82rem; font-weight: 600; color: #555; margin-bottom: 5px; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px 13px; border: 2px solid #e8e8e8; border-radius: 8px; font-size: 0.9rem; font-family: 'Poppins', sans-serif; outline: none; transition: border-color 0.3s; background: #fafafa; }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus { border-color: #e94560; background: white; }
        .form-group textarea { resize: none; height: 75px; }
        .payment-options { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .payment-option { border: 2px solid #e8e8e8; border-radius: 10px; padding: 14px 12px; cursor: pointer; transition: all 0.25s; display: flex; align-items: center; gap: 10px; }
        .payment-option:hover { border-color: #e94560; background: #fff5f7; }
        .payment-option.selected { border-color: #e94560; background: #fff0f3; }
        .payment-option input[type="radio"] { accent-color: #e94560; width: 16px; height: 16px; }
        .payment-option .pay-icon { font-size: 1.4rem; }
        .payment-option .pay-info strong { display: block; font-size: 0.85rem; color: #1a1a2e; }
        .payment-option .pay-info span { font-size: 0.75rem; color: #888; }
        .order-summary-card { background: white; border-radius: 14px; padding: 22px; box-shadow: 0 2px 12px rgba(0,0,0,0.07); position: sticky; top: 80px; height: fit-content; }
        .order-summary-card h3 { font-size: 1rem; font-weight: 700; color: #1a1a2e; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 2px solid #f5f5f5; }
        .order-item-row { display: flex; gap: 12px; align-items: center; padding: 10px 0; border-bottom: 1px solid #f5f5f5; }
        .order-item-row:last-of-type { border-bottom: none; }
        .order-item-row img { width: 55px; height: 55px; object-fit: cover; border-radius: 8px; flex-shrink: 0; }
        .order-item-info { flex: 1; }
        .order-item-info .name { font-size: 0.85rem; font-weight: 600; color: #1a1a2e; }
        .order-item-info .meta { font-size: 0.75rem; color: #888; margin-top: 2px; }
        .order-item-price { font-size: 0.9rem; font-weight: 700; color: #e94560; white-space: nowrap; }
        .price-breakdown { margin-top: 15px; padding-top: 15px; border-top: 2px solid #f5f5f5; }
        .price-row { display: flex; justify-content: space-between; font-size: 0.88rem; color: #555; margin-bottom: 10px; }
        .price-row.total { font-weight: 800; font-size: 1.05rem; color: #1a1a2e; border-top: 2px dashed #e0e0e0; padding-top: 12px; margin-top: 5px; }
        .price-row.total span:last-child { color: #e94560; }
        .free-delivery { color: #28a745 !important; font-weight: 600; }
        .place-order-btn { width: 100%; padding: 14px; font-size: 1rem; font-weight: 700; margin-top: 18px; justify-content: center; border-radius: 10px; }
        .secure-badge { display: flex; align-items: center; justify-content: center; gap: 6px; font-size: 0.78rem; color: #888; margin-top: 10px; }
        .upi-input { display: none; margin-top: 10px; }
        .upi-input.show { display: block; }
        .card-inputs { display: none; margin-top: 10px; }
        .card-inputs.show { display: block; }
        @media(max-width:768px) { .checkout-wrapper { grid-template-columns: 1fr; } .form-row { grid-template-columns: 1fr; } .payment-options { grid-template-columns: 1fr; } }
    </style>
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
            <li><a href="cart.jsp"><i class="fa-solid fa-cart-shopping"></i><span class="nav-label">Cart</span></a></li>
            <li><a href="profile.jsp"><i class="fa-solid fa-circle-user"></i><span class="nav-label">Profile</span></a></li>
            <li><a href="logout"><i class="fa-solid fa-right-from-bracket"></i><span class="nav-label">Logout</span></a></li>
        </ul>
    </div>
</nav>

<!-- Checkout Steps Bar -->
<div style="background:white;border-bottom:1px solid #f0f0f0;padding:12px 0;">
    <div class="container">
        <div style="display:flex;align-items:center;gap:8px;font-size:0.85rem;">
            <span style="color:#28a745;font-weight:600;"><i class="fa-solid fa-check-circle"></i> Cart</span>
            <i class="fa-solid fa-chevron-right" style="color:#ccc;font-size:0.7rem;"></i>
            <span style="color:#e94560;font-weight:700;"><i class="fa-solid fa-circle-dot"></i> Checkout</span>
            <i class="fa-solid fa-chevron-right" style="color:#ccc;font-size:0.7rem;"></i>
            <span style="color:#aaa;">Order Confirmed</span>
        </div>
    </div>
</div>

<div class="container">
    <form action="place-order" method="post" id="checkoutForm">
    <div class="checkout-wrapper">

        <!-- LEFT SIDE -->
        <div class="checkout-left">

            <!-- DELIVERY ADDRESS -->
            <div class="checkout-card">
                <h3><span class="step-num">1</span> Delivery Address</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label>Full Name *</label>
                        <input type="text" name="fullName" value="<%= user.getFullName() != null ? user.getFullName() : "" %>" placeholder="Enter full name" required>
                    </div>
                    <div class="form-group">
                        <label>Phone Number *</label>
                        <input type="tel" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>" placeholder="10-digit mobile number" required pattern="[0-9]{10}">
                    </div>
                </div>
                <div class="form-group">
                    <label>Address Line 1 (House/Flat No, Building) *</label>
                    <input type="text" name="addressLine1" placeholder="e.g. Flat 101, Sunshine Apartments" required>
                </div>
                <div class="form-group">
                    <label>Address Line 2 (Street, Area)</label>
                    <input type="text" name="addressLine2" placeholder="e.g. MG Road, Koregaon Park">
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>City *</label>
                        <input type="text" name="city" placeholder="Enter city" required>
                    </div>
                    <div class="form-group">
                        <label>State *</label>
                        <select name="state" required>
                            <option value="">Select State</option>
                            <option>Andhra Pradesh</option><option>Arunachal Pradesh</option>
                            <option>Assam</option><option>Bihar</option><option>Chhattisgarh</option>
                            <option>Goa</option><option>Gujarat</option><option>Haryana</option>
                            <option>Himachal Pradesh</option><option>Jharkhand</option>
                            <option>Karnataka</option><option>Kerala</option>
                            <option>Madhya Pradesh</option><option>Maharashtra</option>
                            <option>Manipur</option><option>Meghalaya</option><option>Mizoram</option>
                            <option>Nagaland</option><option>Odisha</option><option>Punjab</option>
                            <option>Rajasthan</option><option>Sikkim</option><option>Tamil Nadu</option>
                            <option>Telangana</option><option>Tripura</option>
                            <option>Uttar Pradesh</option><option>Uttarakhand</option>
                            <option>West Bengal</option><option>Delhi</option>
                        </select>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>PIN Code *</label>
                        <input type="text" name="pincode" placeholder="6-digit PIN" required pattern="[0-9]{6}" maxlength="6">
                    </div>
                    <div class="form-group">
                        <label>Landmark (Optional)</label>
                        <input type="text" name="landmark" placeholder="Near school, temple etc.">
                    </div>
                </div>
                <!-- Hidden field for full address -->
                <input type="hidden" name="shippingAddress" id="shippingAddress">
            </div>

            <!-- PAYMENT METHOD -->
            <div class="checkout-card">
                <h3><span class="step-num">2</span> Payment Method</h3>
                <div class="payment-options" style="grid-template-columns:1fr 1fr;">
                    <label class="payment-option selected" onclick="selectPayment(this, 'Cash on Delivery')">
                        <input type="radio" name="paymentMethodRadio" value="Cash on Delivery" checked>
                        <span class="pay-icon">💵</span>
                        <div class="pay-info">
                            <strong>Cash on Delivery</strong>
                            <span>Pay when delivered</span>
                        </div>
                    </label>
                    <label class="payment-option" onclick="selectPayment(this, 'Razorpay')">
                        <input type="radio" name="paymentMethodRadio" value="Razorpay">
                        <span class="pay-icon">💳</span>
                        <div class="pay-info">
                            <strong>Pay Online</strong>
                            <span>Card / UPI / NetBanking</span>
                        </div>
                    </label>
                </div>

                <!-- UPI Input (hidden - only for old UPI option, not needed now) -->
                <div class="upi-input" id="upiInput" style="display:none;"></div>
                <!-- Card Inputs (hidden) -->
                <div class="card-inputs" id="cardInputs" style="display:none;"></div>
                <input type="hidden" name="paymentMethod" id="paymentMethod" value="Cash on Delivery">
            </div>

            <!-- ORDER NOTE -->
            <div class="checkout-card">
                <h3><span class="step-num">3</span> Order Note (Optional)</h3>
                <div class="form-group" style="margin-bottom:0;">
                    <textarea name="orderNote" placeholder="Any special instructions for delivery? e.g. Leave at door, call before delivery..."></textarea>
                </div>
            </div>
        </div>

        <!-- RIGHT SIDE - ORDER SUMMARY -->
        <div>
            <div class="order-summary-card">
                <h3><i class="fa-solid fa-bag-shopping" style="color:#e94560;"></i> Order Summary</h3>

                <!-- Cart Items -->
                <% for (CartItem item : cartItems) { %>
                <div class="order-item-row">
                    <img src="<%= item.getProduct().getImageUrl() %>" alt=""
                         onerror="this.src='https://via.placeholder.com/55x55?text=IMG'">
                    <div class="order-item-info">
                        <div class="name"><%= item.getProduct().getName() %></div>
                        <div class="meta">
                            <% if (item.getSize() != null && !item.getSize().isEmpty()) { %>Size: <%= item.getSize() %> | <% } %>
                            Qty: <%= item.getQuantity() %>
                        </div>
                    </div>
                    <div class="order-item-price">₹<%= String.format("%.0f", item.getSubtotal()) %></div>
                </div>
                <% } %>

                <!-- Price Breakdown -->
                <div class="price-breakdown">
                    <div class="price-row">
                        <span>Subtotal (<%= cartItems.size() %> items)</span>
                        <span>₹<%= String.format("%.0f", total) %></span>
                    </div>
                    <div class="price-row">
                        <span>Delivery Charges</span>
                        <% if (deliveryCharge == 0) { %>
                        <span class="free-delivery">FREE</span>
                        <% } else { %>
                        <span>₹<%= String.format("%.0f", deliveryCharge) %></span>
                        <% } %>
                    </div>
                    <% if (deliveryCharge > 0) { %>
                    <div style="font-size:0.75rem;color:#e94560;margin-bottom:8px;">
                        Add ₹<%= String.format("%.0f", 999 - total) %> more for FREE delivery
                    </div>
                    <% } %>
                    <div class="price-row">
                        <span>Discount</span>
                        <span style="color:#28a745;">-₹0</span>
                    </div>
                    <div class="price-row total">
                        <span>Total Amount</span>
                        <span>₹<%= String.format("%.0f", finalTotal) %></span>
                    </div>
                </div>

                <button type="submit" class="btn-primary place-order-btn">
                    <i class="fa-solid fa-lock"></i> Place Order — ₹<%= String.format("%.0f", finalTotal) %>
                </button>
                <div class="secure-badge">
                    <i class="fa-solid fa-shield-halved" style="color:#28a745;"></i>
                    Safe & Secure Payments. 100% Authentic.
                </div>

                <div style="margin-top:15px;padding-top:15px;border-top:1px solid #f5f5f5;">
                    <div style="display:flex;gap:15px;justify-content:center;flex-wrap:wrap;">
                        <span style="font-size:0.75rem;color:#888;display:flex;align-items:center;gap:4px;"><i class="fa-solid fa-rotate-left" style="color:#e94560;"></i> Easy Returns</span>
                        <span style="font-size:0.75rem;color:#888;display:flex;align-items:center;gap:4px;"><i class="fa-solid fa-truck" style="color:#e94560;"></i> 7-Day Delivery</span>
                        <span style="font-size:0.75rem;color:#888;display:flex;align-items:center;gap:4px;"><i class="fa-solid fa-star" style="color:#e94560;"></i> 100% Genuine</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </form>
</div>

<footer>
    <div class="container">
        <div class="footer-bottom"><span>&copy; 2024 ClothShop. All rights reserved.</span></div>
    </div>
</footer>

<script>
function selectPayment(el, method) {
    document.querySelectorAll('.payment-option').forEach(o => o.classList.remove('selected'));
    el.classList.add('selected');
    document.getElementById('paymentMethod').value = method;
    document.getElementById('upiInput').classList.toggle('show', method === 'UPI');
    document.getElementById('cardInputs').classList.toggle('show', method === 'Credit Card' || method === 'Debit Card');
}

// Build full address before submit
document.getElementById('checkoutForm').addEventListener('submit', function(e) {
    e.preventDefault();

    const line1 = document.querySelector('[name="addressLine1"]').value.trim();
    const line2 = document.querySelector('[name="addressLine2"]').value.trim();
    const city  = document.querySelector('[name="city"]').value.trim();
    const state = document.querySelector('[name="state"]').value.trim();
    const pin   = document.querySelector('[name="pincode"]').value.trim();
    const lm    = document.querySelector('[name="landmark"]').value.trim();
    const name  = document.querySelector('[name="fullName"]').value.trim();
    const phone = document.querySelector('[name="phone"]').value.trim();

    if (!line1 || !city || !state || !pin || !name || !phone) {
        alert('Please fill all required fields!');
        return;
    }

    let addr = name + ', ' + phone + '\n' + line1;
    if (line2) addr += ', ' + line2;
    addr += '\n' + city + ', ' + state + ' - ' + pin;
    if (lm) addr += '\nLandmark: ' + lm;
    document.getElementById('shippingAddress').value = addr;

    const method = document.getElementById('paymentMethod').value;
    if (method === 'Razorpay') {
        showRazorpayModal();
    } else {
        document.getElementById('checkoutForm').submit();
    }
});

// ── MOCK RAZORPAY MODAL ──────────────────────────────────────────────────────
function showRazorpayModal() {
    document.getElementById('rzpModal').style.display = 'flex';
    showRzpTab('card');
}
function closeRzpModal() {
    document.getElementById('rzpModal').style.display = 'none';
}
let currentRzpTab = 'card';

function showRzpTab(tab) {
    document.querySelectorAll('.rzp-tab-btn').forEach(b => b.classList.remove('active'));
    document.querySelectorAll('.rzp-tab-content').forEach(c => c.style.display = 'none');
    document.getElementById('rzp-tab-' + tab).style.display = 'block';
    document.querySelector('[data-tab="' + tab + '"]').classList.add('active');
    currentRzpTab = tab;
    // Reset error on tab change
    const err = document.getElementById('rzpError');
    if (err) err.style.display = 'none';
    // Re-enable pay button
    const btn = document.getElementById('rzpPayBtn');
    if (btn) { btn.disabled = false; btn.innerHTML = 'Pay ₹<%= String.format("%.0f", finalTotal) %>'; }
}
function processRzpPayment() {
    // Validate based on currently active tab
    if (currentRzpTab === 'card') {
        const cardNum = document.getElementById('rzpCardNum').value.replace(/\s/g,'');
        const expiry  = document.getElementById('rzpExpiry').value.trim();
        const cvv     = document.getElementById('rzpCvv').value.trim();
        if (cardNum.length < 16) { showRzpError('Please enter a valid 16-digit card number.'); return; }
        if (!/^\d{2}\/\d{2}$/.test(expiry)) { showRzpError('Please enter a valid expiry date (MM/YY).'); return; }
        if (cvv.length < 3) { showRzpError('Please enter a valid 3-digit CVV.'); return; }

    } else if (currentRzpTab === 'upi') {
        const upiInput = document.querySelector('#rzp-tab-upi input[type="text"]');
        if (!upiInput || !upiInput.value.trim() || !upiInput.value.includes('@')) {
            showRzpError('Please enter a valid UPI ID (e.g. name@upi).'); return;
        }

    } else if (currentRzpTab === 'netbanking') {
        const selectEl = document.querySelector('#rzp-tab-netbanking select');
        const selectedBank = selectEl ? selectEl.value : '';
        // Check if any bank box is highlighted (has red/dark border via onclick)
        const bankBoxes = document.querySelectorAll('#rzp-tab-netbanking .rzp-bank-box');
        let bankSelected = false;
        bankBoxes.forEach(b => { if (b.classList.contains('rzp-selected')) bankSelected = true; });
        if (!bankSelected && (!selectedBank || selectedBank === 'Select Bank')) {
            showRzpError('Please select a bank to continue.'); return;
        }

    } else if (currentRzpTab === 'wallet') {
        const walletBoxes = document.querySelectorAll('#rzp-tab-wallet .rzp-wallet-box');
        let walletSelected = false;
        walletBoxes.forEach(b => { if (b.classList.contains('rzp-selected')) walletSelected = true; });
        if (!walletSelected) {
            showRzpError('Please select a wallet to continue.'); return;
        }
    }

    // All valid — process
    const btn = document.getElementById('rzpPayBtn');
    btn.disabled = true;
    btn.innerHTML = '<span class="rzp-spinner"></span> Processing...';
    setTimeout(function() {
        document.getElementById('rzpModal').style.display = 'none';
        document.getElementById('rzpSuccessModal').style.display = 'flex';
        setTimeout(function() {
            document.getElementById('paymentMethod').value = 'Razorpay - Online';
            document.getElementById('checkoutForm').submit();
        }, 2000);
    }, 2000);
}

function showRzpError(msg) {
    // Show error inside the currently active tab, above its Pay button
    const activeTabEl = document.getElementById('rzp-tab-' + currentRzpTab);
    let err = activeTabEl.querySelector('.rzp-tab-error');
    if (!err) {
        err = document.createElement('div');
        err.className = 'rzp-tab-error';
        err.style.cssText = 'background:#fde8e8;color:#c0392b;padding:10px 14px;border-radius:8px;font-size:0.82rem;font-weight:600;margin-bottom:10px;border:1px solid #f5c6cb;text-align:center;';
        // Insert before the Pay button in active tab
        const payBtn = activeTabEl.querySelector('button[onclick="processRzpPayment()"]');
        activeTabEl.insertBefore(err, payBtn);
    }
    err.textContent = '⚠️ ' + msg;
    err.style.display = 'block';
    setTimeout(() => { err.style.display = 'none'; }, 3500);
}

function selectRzpBox(el, type) {
    // Deselect all boxes of same type
    document.querySelectorAll('.rzp-' + type + '-box').forEach(b => {
        b.classList.remove('rzp-selected');
        b.style.border = '2px solid #e0e0e0';
        b.style.background = 'white';
    });
    // Select clicked
    el.classList.add('rzp-selected');
    el.style.border = '2px solid #072654';
    el.style.background = '#e8f0fe';
    // Reset dropdown if bank selected via box
    if (type === 'bank') {
        const sel = document.getElementById('rzpBankSelect');
        if (sel) sel.value = 'Select Bank';
    }
}

function clearRzpBoxes(type) {
    document.querySelectorAll('.rzp-' + type + '-box').forEach(b => {
        b.classList.remove('rzp-selected');
        b.style.border = '2px solid #e0e0e0';
        b.style.background = 'white';
    });
}

// Card number formatting
document.addEventListener('DOMContentLoaded', function() {
    const cardInput = document.getElementById('cardNum');
    if (cardInput) {
        cardInput.addEventListener('input', function() {
            let v = this.value.replace(/\D/g,'').substring(0,16);
            this.value = v.replace(/(.{4})/g,'$1 ').trim();
        });
    }
    const expiryInput = document.getElementById('expiry');
    if (expiryInput) {
        expiryInput.addEventListener('input', function() {
            let v = this.value.replace(/\D/g,'');
            if (v.length >= 2) v = v.substring(0,2) + '/' + v.substring(2,4);
            this.value = v;
        });
    }
    // Mock Razorpay card input
    const rzpCard = document.getElementById('rzpCardNum');
    if (rzpCard) {
        rzpCard.addEventListener('input', function() {
            let v = this.value.replace(/\D/g,'').substring(0,16);
            this.value = v.replace(/(.{4})/g,'$1 ').trim();
        });
    }
    const rzpExpiry = document.getElementById('rzpExpiry');
    if (rzpExpiry) {
        rzpExpiry.addEventListener('input', function() {
            let v = this.value.replace(/\D/g,'');
            if (v.length >= 2) v = v.substring(0,2) + '/' + v.substring(2,4);
            this.value = v;
        });
    }
});
</script>

<!-- ── MOCK RAZORPAY PAYMENT MODAL ─────────────────────────────────────── -->
<div id="rzpModal" style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.6);z-index:99999;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:12px;width:420px;max-width:95vw;overflow:hidden;box-shadow:0 20px 60px rgba(0,0,0,0.3);">
        <!-- Header -->
        <div style="background:#072654;padding:18px 22px;display:flex;justify-content:space-between;align-items:center;">
            <div style="display:flex;align-items:center;gap:12px;">
                <img src="https://razorpay.com/favicon.ico" style="width:28px;height:28px;border-radius:4px;" onerror="this.style.display='none'">
                <div>
                    <div style="color:white;font-weight:700;font-size:1rem;">ClothShop</div>
                    <div style="color:#aac4ff;font-size:0.78rem;">Secure Payment by Razorpay</div>
                </div>
            </div>
            <div style="text-align:right;">
                <div style="color:#aac4ff;font-size:0.75rem;">Amount</div>
                <div style="color:white;font-weight:800;font-size:1.1rem;">₹<%= String.format("%.0f", finalTotal) %></div>
            </div>
        </div>

        <!-- Tabs -->
        <div style="display:flex;border-bottom:2px solid #f0f0f0;background:#f8f9fa;">
            <button class="rzp-tab-btn active" data-tab="card" onclick="showRzpTab('card')" style="flex:1;padding:12px;border:none;background:transparent;font-size:0.82rem;font-weight:600;cursor:pointer;color:#072654;border-bottom:2px solid #072654;margin-bottom:-2px;">💳 Card</button>
            <button class="rzp-tab-btn" data-tab="upi" onclick="showRzpTab('upi')" style="flex:1;padding:12px;border:none;background:transparent;font-size:0.82rem;font-weight:600;cursor:pointer;color:#666;">📱 UPI</button>
            <button class="rzp-tab-btn" data-tab="netbanking" onclick="showRzpTab('netbanking')" style="flex:1;padding:12px;border:none;background:transparent;font-size:0.82rem;font-weight:600;cursor:pointer;color:#666;">🏦 NetBanking</button>
            <button class="rzp-tab-btn" data-tab="wallet" onclick="showRzpTab('wallet')" style="flex:1;padding:12px;border:none;background:transparent;font-size:0.82rem;font-weight:600;cursor:pointer;color:#666;">👛 Wallet</button>
        </div>

        <!-- Card Tab -->
        <div id="rzp-tab-card" class="rzp-tab-content" style="padding:22px;">
            <div style="margin-bottom:14px;">
                <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">Card Number</label>
                <input id="rzpCardNum" type="text" placeholder="4111 1111 1111 1111" maxlength="19"
                    style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.95rem;font-family:'Poppins',sans-serif;outline:none;">
            </div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:14px;">
                <div>
                    <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">Expiry (MM/YY)</label>
                    <input id="rzpExpiry" type="text" placeholder="12/26" maxlength="5"
                        style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.95rem;font-family:'Poppins',sans-serif;outline:none;">
                </div>
                <div>
                    <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">CVV</label>
                    <input id="rzpCvv" type="password" placeholder="•••" maxlength="3"
                        style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.95rem;font-family:'Poppins',sans-serif;outline:none;">
                </div>
            </div>
            <div style="margin-bottom:18px;">
                <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">Name on Card</label>
                <input type="text" placeholder="Your Name"
                    style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.95rem;font-family:'Poppins',sans-serif;outline:none;">
            </div>
            <div style="background:#f0f7ff;border-radius:8px;padding:10px 14px;margin-bottom:16px;font-size:0.78rem;color:#0066cc;">
                🔒 Test Card: <strong>4111 1111 1111 1111</strong> | Expiry: <strong>12/26</strong> | CVV: <strong>123</strong>
            </div>
            <button id="rzpPayBtn" onclick="processRzpPayment()" style="width:100%;padding:13px;background:linear-gradient(135deg,#072654,#1a56db);color:white;border:none;border-radius:8px;font-size:1rem;font-weight:700;cursor:pointer;font-family:'Poppins',sans-serif;">
                Pay ₹<%= String.format("%.0f", finalTotal) %>
            </button>
        </div>

        <!-- UPI Tab -->
        <div id="rzp-tab-upi" class="rzp-tab-content" style="display:none;padding:22px;">
            <div style="margin-bottom:16px;">
                <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">Enter UPI ID</label>
                <input type="text" placeholder="yourname@upi"
                    style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.95rem;font-family:'Poppins',sans-serif;outline:none;">
            </div>
            <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:18px;">
                <div onclick="this.style.border='2px solid #072654'" style="border:2px solid #e0e0e0;border-radius:8px;padding:12px;text-align:center;cursor:pointer;">
                    <div style="font-size:1.5rem;">G</div><div style="font-size:0.72rem;color:#555;margin-top:3px;">GPay</div>
                </div>
                <div onclick="this.style.border='2px solid #072654'" style="border:2px solid #e0e0e0;border-radius:8px;padding:12px;text-align:center;cursor:pointer;">
                    <div style="font-size:1.5rem;">📱</div><div style="font-size:0.72rem;color:#555;margin-top:3px;">PhonePe</div>
                </div>
                <div onclick="this.style.border='2px solid #072654'" style="border:2px solid #e0e0e0;border-radius:8px;padding:12px;text-align:center;cursor:pointer;">
                    <div style="font-size:1.5rem;">P</div><div style="font-size:0.72rem;color:#555;margin-top:3px;">Paytm</div>
                </div>
            </div>
            <button onclick="processRzpPayment()" style="width:100%;padding:13px;background:linear-gradient(135deg,#072654,#1a56db);color:white;border:none;border-radius:8px;font-size:1rem;font-weight:700;cursor:pointer;font-family:'Poppins',sans-serif;">
                Pay ₹<%= String.format("%.0f", finalTotal) %>
            </button>
        </div>

        <!-- NetBanking Tab -->
        <div id="rzp-tab-netbanking" class="rzp-tab-content" style="display:none;padding:22px;">
            <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:16px;">
                <% String[] banks = {"SBI","HDFC","ICICI","Axis","Kotak","PNB"}; for(String b : banks) { %>
                <div class="rzp-bank-box" onclick="selectRzpBox(this,'bank')"
                     style="border:2px solid #e0e0e0;border-radius:8px;padding:12px;text-align:center;cursor:pointer;font-size:0.8rem;font-weight:600;color:#333;transition:all 0.2s;">
                    <%= b %>
                </div>
                <% } %>
            </div>
            <div style="margin-bottom:16px;">
                <label style="font-size:0.8rem;font-weight:600;color:#444;display:block;margin-bottom:5px;">Or select other bank</label>
                <select id="rzpBankSelect" onchange="if(this.value!='Select Bank'){clearRzpBoxes('bank');}"
                        style="width:100%;padding:11px 13px;border:2px solid #e0e0e0;border-radius:8px;font-size:0.9rem;font-family:'Poppins',sans-serif;outline:none;">
                    <option>Select Bank</option>
                    <option>Bank of Baroda</option><option>Canara Bank</option>
                    <option>Union Bank</option><option>Yes Bank</option>
                    <option>IndusInd Bank</option>
                </select>
            </div>
            <button onclick="processRzpPayment()" style="width:100%;padding:13px;background:linear-gradient(135deg,#072654,#1a56db);color:white;border:none;border-radius:8px;font-size:1rem;font-weight:700;cursor:pointer;font-family:'Poppins',sans-serif;">
                Pay ₹<%= String.format("%.0f", finalTotal) %>
            </button>
        </div>

        <!-- Wallet Tab -->
        <div id="rzp-tab-wallet" class="rzp-tab-content" style="display:none;padding:22px;">
            <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:10px;margin-bottom:18px;">
                <% String[] wallets = {"Paytm","Mobikwik","Freecharge","Airtel Money"}; for(String w : wallets) { %>
                <div class="rzp-wallet-box" onclick="selectRzpBox(this,'wallet')"
                     style="border:2px solid #e0e0e0;border-radius:8px;padding:14px;text-align:center;cursor:pointer;font-size:0.85rem;font-weight:600;color:#333;transition:all 0.2s;">
                    👛 <%= w %>
                </div>
                <% } %>
            </div>
            <button onclick="processRzpPayment()" style="width:100%;padding:13px;background:linear-gradient(135deg,#072654,#1a56db);color:white;border:none;border-radius:8px;font-size:1rem;font-weight:700;cursor:pointer;font-family:'Poppins',sans-serif;">
                Pay ₹<%= String.format("%.0f", finalTotal) %>
            </button>
        </div>

        <!-- Footer -->
        <div style="padding:12px 22px;background:#f8f9fa;border-top:1px solid #eee;display:flex;justify-content:space-between;align-items:center;">
            <span style="font-size:0.72rem;color:#888;">🔒 256-bit SSL Secured</span>
            <button onclick="closeRzpModal()" style="background:none;border:none;color:#888;font-size:0.8rem;cursor:pointer;">✕ Cancel</button>
        </div>
    </div>
</div>

<!-- ── SUCCESS ANIMATION MODAL ─────────────────────────────────────────── -->
<div id="rzpSuccessModal" style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.6);z-index:99999;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:16px;padding:40px;text-align:center;max-width:320px;width:90%;">
        <div style="font-size:4rem;margin-bottom:10px;">✅</div>
        <h3 style="color:#28a745;font-size:1.3rem;margin-bottom:8px;">Payment Successful!</h3>
        <p style="color:#666;font-size:0.9rem;">₹<%= String.format("%.0f", finalTotal) %> paid successfully</p>
        <p style="color:#888;font-size:0.8rem;margin-top:8px;">Placing your order...</p>
        <div style="margin-top:15px;height:4px;background:#e0e0e0;border-radius:2px;overflow:hidden;">
            <div style="height:100%;background:#28a745;animation:progress 2s linear forwards;"></div>
        </div>
    </div>
</div>

<style>
.rzp-tab-btn.active { color:#072654 !important; border-bottom:2px solid #072654 !important; margin-bottom:-2px; }
.rzp-spinner { display:inline-block;width:16px;height:16px;border:2px solid rgba(255,255,255,0.3);border-top-color:white;border-radius:50%;animation:spin 0.8s linear infinite;vertical-align:middle;margin-right:6px; }
@keyframes spin { to { transform:rotate(360deg); } }
@keyframes progress { from{width:0} to{width:100%} }
</style>
<script src="js/script.js"></script>
</body>
</html>
