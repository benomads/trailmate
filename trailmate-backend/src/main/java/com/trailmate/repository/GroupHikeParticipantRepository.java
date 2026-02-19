package com.trailmate.repository;

import com.trailmate.entity.GroupHikeParticipant;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface GroupHikeParticipantRepository extends JpaRepository<GroupHikeParticipant, Long> {

    List<GroupHikeParticipant> findByGroupHikeId(Long groupHikeId);

    boolean existsByGroupHikeIdAndUserId(Long groupHikeId, Long userId);

    void deleteByGroupHikeIdAndUserId(Long groupHikeId, Long userId);

    long countByGroupHikeId(Long groupHikeId);

    long countByUserId(Long userId);
}
