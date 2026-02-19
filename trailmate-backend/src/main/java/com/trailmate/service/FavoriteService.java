package com.trailmate.service;

import com.trailmate.entity.Favorite;
import com.trailmate.repository.FavoriteRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class FavoriteService {

    @Autowired
    private FavoriteRepository favoriteRepository;

    public List<Favorite> getUserFavorites(Long userId) {
        return favoriteRepository.findByUserId(userId);
    }

    public List<Favorite> getUserFavoritesByType(Long userId, String itemType) {
        return favoriteRepository.findByUserIdAndItemType(userId, itemType);
    }

    public boolean isFavorite(Long userId, Long itemId, String itemType) {
        return favoriteRepository.existsByUserIdAndItemIdAndItemType(userId, itemId, itemType);
    }

    public Favorite addFavorite(Long userId, Long itemId, String itemType) {
        if (isFavorite(userId, itemId, itemType)) {
            return favoriteRepository.findByUserIdAndItemIdAndItemType(userId, itemId, itemType).get();
        }
        Favorite favorite = new Favorite(userId, itemId, itemType);
        return favoriteRepository.save(favorite);
    }

    @Transactional
    public void removeFavorite(Long userId, Long itemId, String itemType) {
        favoriteRepository.deleteByUserIdAndItemIdAndItemType(userId, itemId, itemType);
    }

    public List<Long> getFavoriteItemIds(Long userId, String itemType) {
        return favoriteRepository.findByUserIdAndItemType(userId, itemType)
                .stream()
                .map(Favorite::getItemId)
                .toList();
    }
}
