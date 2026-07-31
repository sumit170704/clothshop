package com.clothshop.dao;

import com.clothshop.model.Product;
import com.clothshop.model.WishlistItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WishlistDAO {
    private ProductDAO productDAO = new ProductDAO();

    public boolean addToWishlist(int userId, int productId) {
        if (isInWishlist(userId, productId)) return true; // already in wishlist
        String query = "INSERT INTO wishlist (user_id, product_id) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<WishlistItem> getWishlistItems(int userId) {
        List<WishlistItem> items = new ArrayList<>();
        String query = "SELECT * FROM wishlist WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                WishlistItem item = new WishlistItem();
                item.setWishlistId(rs.getInt("wishlist_id"));
                item.setUserId(rs.getInt("user_id"));
                item.setProduct(productDAO.getProductById(rs.getInt("product_id")));
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean removeFromWishlist(int wishlistId) {
        String query = "DELETE FROM wishlist WHERE wishlist_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, wishlistId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isInWishlist(int userId, int productId) {
        String query = "SELECT wishlist_id FROM wishlist WHERE user_id = ? AND product_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            return pstmt.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
