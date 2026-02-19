package com.trailmate.repository;

import com.trailmate.entity.GroupHike;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface GroupHikeRepository extends JpaRepository<GroupHike, Long> {
    
    List<GroupHike> findByDateGreaterThanEqual(LocalDate date);
    
    List<GroupHike> findByOrganizerId(Long organizerId);
    
    List<GroupHike> findByDifficulty(String difficulty);

    List<GroupHike> findByPublishedTrue();

    List<GroupHike> findByDateGreaterThanEqualAndPublishedTrue(LocalDate date);
}
