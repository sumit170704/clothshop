package com.clothshop.dao;

import com.clothshop.model.CartItem;
import com.clothshop.model.Order;
import com.clothshop.model.OrderItem;
import com.clothshop.model.Product;
import java.sql.*;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class OrderDAO {
    private ProductDAO productDAO = new ProductDAO();
    private CartDAO cartDAO = new CartDAO();

    public int placeOrder(int userId, double totalAmount, String shippingAddress, String paymentMethod) {
        int orderId = -1;
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DAY_OF_MONTH, 7);
        java.sql.Date deliveryDate = new java.sql.Date(cal.getTimeInMillis());

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // Try with delivery_date, fallback without
                int generated = -1;
                try {
                    String orderQuery = "INSERT INTO orders (user_id, total_amount, shipping_address, payment_method, delivery_date) VALUES (?, ?, ?, ?, ?)";
                    try (PreparedStatement orderStmt = conn.prepareStatement(orderQuery, Statement.RETURN_GENERATED_KEYS)) {
                        orderStmt.setInt(1, userId);
                        orderStmt.setDouble(2, totalAmount);
                        orderStmt.setString(3, shippingAddress);
                        orderStmt.setString(4, paymentMethod);
                        orderStmt.setDate(5, deliveryDate);
                        orderStmt.executeUpdate();
                        ResultSet rs = orderStmt.getGeneratedKeys();
                        if (rs.next()) generated = rs.getInt(1);
                    }
                } catch (SQLException e) {
                    // Fallback without delivery_date
                    String orderQuery = "INSERT INTO orders (user_id, total_amount, shipping_address, payment_method) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement orderStmt = conn.prepareStatement(orderQuery, Statement.RETURN_GENERATED_KEYS)) {
                        orderStmt.setInt(1, userId);
                        orderStmt.setDouble(2, totalAmount);
                        orderStmt.setString(3, shippingAddress);
                        orderStmt.setString(4, paymentMethod);
                        orderStmt.executeUpdate();
                        ResultSet rs = orderStmt.getGeneratedKeys();
                        if (rs.next()) generated = rs.getInt(1);
                    }
                }
                orderId = generated;

                List<CartItem> cartItems = cartDAO.getCartItems(conn, userId);

                // Try with size column, fallback without
                try {
                    String itemQuery = "INSERT INTO order_items (order_id, product_id, quantity, price, size) VALUES (?, ?, ?, ?, ?)";
                    try (PreparedStatement itemStmt = conn.prepareStatement(itemQuery)) {
                        for (CartItem item : cartItems) {
                            itemStmt.setInt(1, orderId);
                            itemStmt.setInt(2, item.getProduct().getProductId());
                            itemStmt.setInt(3, item.getQuantity());
                            itemStmt.setDouble(4, item.getProduct().getPrice());
                            itemStmt.setString(5, item.getSize() != null ? item.getSize() : "M");
                            itemStmt.addBatch();
                            productDAO.updateStock(conn, item.getProduct().getProductId(), item.getQuantity());
                        }
                        itemStmt.executeBatch();
                    }
                } catch (SQLException e) {
                    String itemQuery = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement itemStmt = conn.prepareStatement(itemQuery)) {
                        for (CartItem item : cartItems) {
                            itemStmt.setInt(1, orderId);
                            itemStmt.setInt(2, item.getProduct().getProductId());
                            itemStmt.setInt(3, item.getQuantity());
                            itemStmt.setDouble(4, item.getProduct().getPrice());
                            itemStmt.addBatch();
                            productDAO.updateStock(conn, item.getProduct().getProductId(), item.getQuantity());
                        }
                        itemStmt.executeBatch();
                    }
                }

                cartDAO.clearCart(conn, userId);
                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
                return -1;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
        return orderId;
    }

    public boolean cancelOrder(int orderId, int userId, String reason) {
        String checkQuery = "SELECT status FROM orders WHERE order_id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkQuery)) {
            checkStmt.setInt(1, orderId);
            checkStmt.setInt(2, userId);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next()) {
                String status = rs.getString("status");
                if (!"pending".equals(status) && !"processing".equals(status)) return false;
            } else return false;

            try {
                String query = "UPDATE orders SET status = 'cancelled', cancel_reason = ? WHERE order_id = ? AND user_id = ?";
                try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                    pstmt.setString(1, reason);
                    pstmt.setInt(2, orderId);
                    pstmt.setInt(3, userId);
                    return pstmt.executeUpdate() > 0;
                }
            } catch (SQLException e) {
                // Fallback without cancel_reason
                String query = "UPDATE orders SET status = 'cancelled' WHERE order_id = ? AND user_id = ?";
                try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                    pstmt.setInt(1, orderId);
                    pstmt.setInt(2, userId);
                    return pstmt.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Order> getUserOrders(int userId) {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) orders.add(extractOrder(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT * FROM orders ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            ResultSet rs = stmt.executeQuery(query);
            while (rs.next()) orders.add(extractOrder(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public Order getOrderById(int orderId) {
        String query = "SELECT * FROM orders WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) return extractOrder(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String query = "UPDATE orders SET status = ? WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Order extractOrder(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));
        order.setOrderDate(rs.getTimestamp("order_date"));
        order.setTotalAmount(rs.getDouble("total_amount"));
        order.setShippingAddress(rs.getString("shipping_address"));
        order.setPaymentMethod(rs.getString("payment_method"));
        order.setStatus(rs.getString("status"));
        try { order.setDeliveryDate(rs.getDate("delivery_date")); } catch (SQLException e) { /* column missing */ }
        try { order.setCancelReason(rs.getString("cancel_reason")); } catch (SQLException e) { /* column missing */ }
        order.setItems(getOrderItems(order.getOrderId()));
        return order;
    }

    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String query = "SELECT * FROM order_items WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setOrderItemId(rs.getInt("order_item_id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                try { item.setSize(rs.getString("size")); } catch (SQLException e) { item.setSize(""); }
                item.setProduct(productDAO.getProductById(rs.getInt("product_id")));
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }
}
