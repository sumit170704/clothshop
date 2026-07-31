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

public class Product {
    private int productId;
    private String name;
    private String category;
    private double price;
    private String description;
    private String imageUrl;
    private int stock;
    private String sizes;

    public Product() {}
    
    public Product(int productId, String name, String category, double price, 
                   String description, String imageUrl, int stock) {
        this.productId = productId;
        this.name = name;
        this.category = category;
        this.price = price;
        this.description = description;
        this.imageUrl = imageUrl;
        this.stock = stock;
    }
    
    // Getters and Setters
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getSizes() { return sizes; }
    public void setSizes(String sizes) { this.sizes = sizes; }

    public String[] getSizeArray() {
        if (sizes == null || sizes.isEmpty()) return new String[]{"S","M","L","XL","XXL"};
        return sizes.split(",");
    }
}
