package com.trailmate.controller;

import com.trailmate.entity.Favorite;
import com.trailmate.service.FavoriteService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/favorites")
public class FavoriteController {

    @Autowired
    private FavoriteService favoriteService;

    @GetMapping("/user/{userId}")
    public List<Favorite> getUserFavorites(@PathVariable Long userId) {
        return favoriteService.getUserFavorites(userId);
    }

    @GetMapping("/user/{userId}/trails")
    public List<Long> getUserFavoriteTrails(@PathVariable Long userId) {
        return favoriteService.getFavoriteItemIds(userId, "trail");
    }

    @GetMapping("/user/{userId}/products")
    public List<Long> getUserFavoriteProducts(@PathVariable Long userId) {
        return favoriteService.getFavoriteItemIds(userId, "product");
    }

    @GetMapping("/check")
    public Map<String, Boolean> checkFavorite(
            @RequestParam Long userId,
            @RequestParam Long itemId,
            @RequestParam String itemType) {
        boolean isFavorite = favoriteService.isFavorite(userId, itemId, itemType);
        return Map.of("isFavorite", isFavorite);
    }

    @PostMapping
    public Favorite addFavorite(@RequestBody Map<String, Object> request) {
        Long userId = Long.valueOf(request.get("userId").toString());
        Long itemId = Long.valueOf(request.get("itemId").toString());
        String itemType = request.get("itemType").toString();
        return favoriteService.addFavorite(userId, itemId, itemType);
    }

    @DeleteMapping
    public ResponseEntity<?> removeFavorite(
            @RequestParam Long userId,
            @RequestParam Long itemId,
            @RequestParam String itemType) {
        favoriteService.removeFavorite(userId, itemId, itemType);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/toggle")
    public Map<String, Object> toggleFavorite(@RequestBody Map<String, Object> request) {
        Long userId = Long.valueOf(request.get("userId").toString());
        Long itemId = Long.valueOf(request.get("itemId").toString());
        String itemType = request.get("itemType").toString();

        boolean wasFavorite = favoriteService.isFavorite(userId, itemId, itemType);
        if (wasFavorite) {
            favoriteService.removeFavorite(userId, itemId, itemType);
            return Map.of("isFavorite", false, "message", "Removed from favorites");
        } else {
            favoriteService.addFavorite(userId, itemId, itemType);
            return Map.of("isFavorite", true, "message", "Added to favorites");
        }
    }
}
