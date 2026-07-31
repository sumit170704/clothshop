# 👕 Cloth Shop Management System (JSP)

A **JSP-based Cloth Shop Management System** developed using **Java EE** that provides a complete online shopping experience. The application allows users to browse clothing products, manage their shopping cart, place orders, and track their order status in real time.

The system also includes an **Admin Panel** for managing products, categories, and customer orders. When the admin updates an order status (such as **Dispatched**, **Out for Delivery**, or **Delivered**), the user can instantly view the latest status from their account.

This project is built using **Java, JSP, Servlets, MySQL, and Apache Tomcat**, demonstrating the fundamentals of Java EE web application development.

---

# 📌 Project Overview

The Cloth Shop Management System is a dynamic e-commerce web application designed to simplify online clothing shopping.

Customers can browse products by category, register/login, add items to their shopping cart, place orders, cancel orders (when applicable), and monitor the delivery progress of their orders. Administrators can efficiently manage products, categories, and order statuses through the admin panel.

---

# ✨ Features

## 👤 User Features

- User Registration & Login
- Secure Session Management
- Browse Clothing Products
- Men Collection
- Women Collection
- Kids Collection
- View Product Details
- Shopping Cart
- Add to Cart
- Remove from Cart
- Update Cart Quantity
- Place Orders
- Cancel Orders
- View Order History
- Real-Time Order Tracking
- Logout

---

## 👨‍💼 Admin Features

- Admin Login
- Add New Products
- Update Product Details
- Delete Products
- Manage Product Categories
- View Customer Orders
- Update Order Status
- Manage Inventory

---

# 🚚 Order Tracking

After placing an order, customers can monitor the latest delivery status and cancel their order (before it is shipped, depending on system rules).

Example Order Status:

- 🟡 Order Placed
- 📦 Dispatched
- 🚚 Out for Delivery
- ✅ Delivered
- ❌ Cancelled

Whenever the admin updates the order status, it is automatically reflected in the user's order tracking page.

---

# 🛍️ Product Categories

The application provides separate clothing collections for:

- 👔 Men
- 👗 Women
- 🧒 Kids

Each category contains its own products for easy browsing.

---

# 🛠️ Tech Stack

## Backend

- Java
- JSP (JavaServer Pages)
- Servlets
- JDBC

## Frontend

- HTML5
- CSS3
- JavaScript

## Database

- MySQL

## Server

- Apache Tomcat

## Development Tool

- NetBeans IDE

---

# 📂 Project Workflow

```text
User Registration / Login
          │
          ▼
Browse Categories
(Men | Women | Kids)
          │
          ▼
View Products
          │
          ▼
Add to Cart
          │
          ▼
Checkout
          │
          ▼
Place Order
          │
          ▼
Admin Receives Order
          │
          ▼
Admin Updates Status
          │
          ▼
User Tracks Order
          │
          ▼
Delivered Successfully
```

---

# 📦 Modules

## 👤 User Module

- Registration
- Login
- Product Browsing
- Shopping Cart
- Checkout
- Order Tracking

---

## 👕 Product Module

- Product Listing
- Product Categories
- Product Details

---

## 🛒 Shopping Cart Module

- Add Items
- Remove Items
- Update Quantity
- Checkout

---

## 📦 Order Module

- Place Orders
- Cancel Orders
- View Orders
- Track Orders
- Order Status Updates

---

## 👨‍💼 Admin Module

- Product Management
- Category Management
- Customer Order Management
- Order Status Updates

---

## 💾 Database Module

- Users
- Products
- Categories
- Cart
- Orders
- Order Status

---

# 📂 Project Structure

read project_structure.txt

---

# ⚙️ Installation

## Clone Repository

```bash
git clone https://github.com/your-username/Cloth-Shop-Management-System.git
```

## Open Project

Import the project into **NetBeans IDE**.

## Configure Database

- Install MySQL
- Create the project database
- Import the SQL file
- Update JDBC database credentials

## Configure Apache Tomcat

- Install Apache Tomcat
- Configure Tomcat in NetBeans
- Deploy the project

## Run Project

```text
http://localhost:8080/ClothShop
```

---

# 💻 Technologies Used

- Java
- JSP
- Servlets
- JDBC
- HTML5
- CSS3
- JavaScript
- MySQL
- Apache Tomcat
- NetBeans IDE

---

# 🎯 Learning Outcomes

This project helped in understanding:

- Java EE Development
- JSP & Servlets
- JDBC Connectivity
- Session Management
- CRUD Operations
- MVC Architecture
- Shopping Cart Implementation
- Order Management System
- Real-Time Order Tracking
- MySQL Integration
- Dynamic Web Pages
- Apache Tomcat Deployment

---

# 🚀 Future Improvements

- Online Payment Gateway
- Email Notifications
- Product Reviews & Ratings
- Wishlist
- Discount Coupons
- Advanced Search & Filters
- Responsive Mobile UI
- Invoice Generation
- Dashboard Analytics
- Multi-Admin Support

---

# ⚠️ Disclaimer

This project was developed for educational and learning purposes as part of the **Web Technology** subject.

---

# 👨‍💻 Author

**Sumit Darji**

MCA Student

Java | JSP | Servlets | JDBC | MySQL | Apache Tomcat | Web Development

---

# ⭐ If you found this project useful,

Please consider giving this repository a **Star ⭐** on GitHub.