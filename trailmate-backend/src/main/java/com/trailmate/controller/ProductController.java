package com.trailmate.controller;

import com.trailmate.dto.CreateProductRequest;
import com.trailmate.dto.ProductDTO;
import com.trailmate.entity.Product;
import com.trailmate.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/products")
public class ProductController {

    @Autowired
    private ProductService productService;

    @GetMapping
    public List<ProductDTO> getAllProducts() {
        return productService.getAllProducts().stream()
                .map(ProductDTO::fromEntity)
                .collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public ProductDTO getProductById(@PathVariable Long id) {
        return ProductDTO.fromEntity(productService.getProductById(id));
    }

    @GetMapping("/category/{category}")
    public List<ProductDTO> getProductsByCategory(@PathVariable String category) {
        return productService.getProductsByCategory(category).stream()
                .map(ProductDTO::fromEntity)
                .collect(Collectors.toList());
    }

    @GetMapping("/brand/{brand}")
    public List<ProductDTO> getProductsByBrand(@PathVariable String brand) {
        return productService.getProductsByBrand(brand).stream()
                .map(ProductDTO::fromEntity)
                .collect(Collectors.toList());
    }

    @GetMapping("/search")
    public List<ProductDTO> searchProducts(@RequestParam String query) {
        return productService.searchProducts(query).stream()
                .map(ProductDTO::fromEntity)
                .collect(Collectors.toList());
    }

    @PostMapping
    public ProductDTO createProduct(@RequestBody CreateProductRequest request) {
        Product product = new Product();
        product.setName(request.getName());
        product.setBrand(request.getBrand());
        product.setPrice(request.getPrice());
        product.setOriginalPrice(request.getOriginalPrice());
        product.setCategory(request.getCategory());
        product.setCondition(request.getCondition());
        product.setFeatures(request.getFeatures());
        product.setAiRecommendation(request.getAiRecommendation());
        product.setImageUrl(request.getImageUrl());
        product.setSellerName(request.getSellerName());
        product.setSellerType(request.getSellerType());
        product.setSellerLocation(request.getSellerLocation());
        product.setSellerRating(request.getSellerRating());
        product.setRating(0.0);
        product.setReviews(0);

        return ProductDTO.fromEntity(productService.createProduct(product));
    }

    @PutMapping("/{id}")
    public ProductDTO updateProduct(@PathVariable Long id, @RequestBody Product product) {
        return ProductDTO.fromEntity(productService.updateProduct(id, product));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteProduct(@PathVariable Long id) {
        productService.deleteProduct(id);
        return ResponseEntity.ok().build();
    }
}
