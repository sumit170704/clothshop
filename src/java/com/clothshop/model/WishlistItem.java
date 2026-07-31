/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.clothshop.model;

/**
 *
 * @author sumit
 */

public class WishlistItem {
    private int wishlistId;
    private int userId;
    private Product product;
    
    public WishlistItem() {}
    
    public WishlistItem(int wishlistId, Product product) {
        this.wishlistId = wishlistId;
        this.product = product;
    }
    
    // Getters and Setters
    public int getWishlistId() { return wishlistId; }
    public void setWishlistId(int wishlistId) { this.wishlistId = wishlistId; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }
}