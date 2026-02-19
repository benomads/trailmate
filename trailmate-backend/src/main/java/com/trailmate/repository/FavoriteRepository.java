package com.trailmate.repository;

import com.trailmate.entity.Favorite;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FavoriteRepository extends JpaRepository<Favorite, Long> {

    List<Favorite> findByUserIdAndItemType(Long userId, String itemType);

    List<Favorite> findByUserId(Long userId);

    Optional<Favorite> findByUserIdAndItemIdAndItemType(Long userId, Long itemId, String itemType);

    boolean existsByUserIdAndItemIdAndItemType(Long userId, Long itemId, String itemType);

    void deleteByUserIdAndItemIdAndItemType(Long userId, Long itemId, String itemType);
}
