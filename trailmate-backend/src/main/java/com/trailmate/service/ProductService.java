package com.trailmate.service;

import com.trailmate.entity.Product;
import com.trailmate.exception.ResourceNotFoundException;
import com.trailmate.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    @Autowired
    private ProductRepository productRepository;

    public List<Product> getAllProducts() {
        return productRepository.findByPublishedTrue();
    }

    public List<Product> getAllProductsIncludingUnpublished() {
        return productRepository.findAll();
    }

    public Product getProductById(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product not found with id: " + id));
    }

    public List<Product> getProductsByCategory(String category) {
        return productRepository.findByCategoryAndPublishedTrue(category);
    }

    public List<Product> getProductsByBrand(String brand) {
        return productRepository.findByBrandAndPublishedTrue(brand);
    }

    public List<Product> searchProducts(String query) {
        return productRepository.findByNameContainingIgnoreCaseAndPublishedTrue(query);
    }

    public Product createProduct(Product product) {
        return productRepository.save(product);
    }

    public Product updateProduct(Long id, Product productDetails) {
        Product product = getProductById(id);

        product.setName(productDetails.getName());
        product.setBrand(productDetails.getBrand());
        product.setPrice(productDetails.getPrice());
        product.setOriginalPrice(productDetails.getOriginalPrice());
        product.setRating(productDetails.getRating());
        product.setReviews(productDetails.getReviews());
        product.setCategory(productDetails.getCategory());
        product.setCondition(productDetails.getCondition());
        product.setImageUrl(productDetails.getImageUrl());
        product.setAiRecommendation(productDetails.getAiRecommendation());
        product.setSellerName(productDetails.getSellerName());
        product.setSellerType(productDetails.getSellerType());
        product.setSellerLocation(productDetails.getSellerLocation());
        product.setSellerRating(productDetails.getSellerRating());
        product.setFeatures(productDetails.getFeatures());
        if (productDetails.getPublished() != null) {
            product.setPublished(productDetails.getPublished());
        }

        return productRepository.save(product);
    }

    public void deleteProduct(Long id) {
        Product product = getProductById(id);
        productRepository.delete(product);
    }
}
