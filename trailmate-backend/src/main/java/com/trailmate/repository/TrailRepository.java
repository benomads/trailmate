package com.trailmate.repository;

import com.trailmate.entity.Trail;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TrailRepository extends JpaRepository<Trail, Long> {
    
    List<Trail> findByDifficulty(String difficulty);
    
    List<Trail> findByLocationContainingIgnoreCase(String location);
    
    List<Trail> findByNameContainingIgnoreCase(String name);

    List<Trail> findByPublishedTrue();

    List<Trail> findByDifficultyAndPublishedTrue(String difficulty);

    List<Trail> findByNameContainingIgnoreCaseAndPublishedTrue(String name);

    List<Trail> findByLocationContainingIgnoreCaseAndPublishedTrue(String location);
}
