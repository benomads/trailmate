package com.trailmate.dto;

import com.trailmate.entity.Product;

import java.util.List;

public class ProductDTO {
    private Long id;
    private String name;
    private String brand;
    private Double price;
    private Double originalPrice;
    private Double rating;
    private Integer reviews;
    private String category;
    private String condition;
    private List<String> features;
    private SellerDTO seller;
    private String aiRecommendation;
    private String imageUrl;

    public static class SellerDTO {
        private String name;
        private String type;
        private String location;
        private Double rating;

        public SellerDTO() {}

        public SellerDTO(String name, String type, String location, Double rating) {
            this.name = name;
            this.type = type;
            this.location = location;
            this.rating = rating;
        }

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        public String getType() { return type; }
        public void setType(String type) { this.type = type; }
        public String getLocation() { return location; }
        public void setLocation(String location) { this.location = location; }
        public Double getRating() { return rating; }
        public void setRating(Double rating) { this.rating = rating; }
    }

    public ProductDTO() {}

    public static ProductDTO fromEntity(Product product) {
        ProductDTO dto = new ProductDTO();
        dto.setId(product.getId());
        dto.setName(product.getName());
        dto.setBrand(product.getBrand());
        dto.setPrice(product.getPrice());
        dto.setOriginalPrice(product.getOriginalPrice());
        dto.setRating(product.getRating());
        dto.setReviews(product.getReviews());
        dto.setCategory(product.getCategory());
        dto.setCondition(product.getCondition());
        dto.setFeatures(product.getFeatures());
        dto.setAiRecommendation(product.getAiRecommendation());
        dto.setImageUrl(product.getImageUrl());

        SellerDTO seller = new SellerDTO(
            product.getSellerName(),
            product.getSellerType(),
            product.getSellerLocation(),
            product.getSellerRating()
        );
        dto.setSeller(seller);

        return dto;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }

    public Double getOriginalPrice() { return originalPrice; }
    public void setOriginalPrice(Double originalPrice) { this.originalPrice = originalPrice; }

    public Double getRating() { return rating; }
    public void setRating(Double rating) { this.rating = rating; }

    public Integer getReviews() { return reviews; }
    public void setReviews(Integer reviews) { this.reviews = reviews; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getCondition() { return condition; }
    public void setCondition(String condition) { this.condition = condition; }

    public List<String> getFeatures() { return features; }
    public void setFeatures(List<String> features) { this.features = features; }

    public SellerDTO getSeller() { return seller; }
    public void setSeller(SellerDTO seller) { this.seller = seller; }

    public String getAiRecommendation() { return aiRecommendation; }
    public void setAiRecommendation(String aiRecommendation) { this.aiRecommendation = aiRecommendation; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}
