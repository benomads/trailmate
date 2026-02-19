package com.trailmate.repository;

import com.trailmate.entity.HikingHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface HikingHistoryRepository extends JpaRepository<HikingHistory, Long> {

    List<HikingHistory> findByUserIdOrderByDateDesc(Long userId);

    long countByUserId(Long userId);

    @Query("SELECT COUNT(DISTINCT h.date) FROM HikingHistory h WHERE h.userId = :userId")
    long countDistinctDatesByUserId(@Param("userId") Long userId);

    @Query("SELECT h.trailName, COUNT(h) as cnt FROM HikingHistory h WHERE h.userId = :userId GROUP BY h.trailName ORDER BY cnt DESC")
    List<Object[]> findTrailVisitCountsByUserId(@Param("userId") Long userId);

    @Query("SELECT FUNCTION('TO_CHAR', h.date, 'YYYY-MM') as month, COUNT(h) as hikes, " +
           "COALESCE(SUM(h.elevation), 0) as elevation " +
           "FROM HikingHistory h WHERE h.userId = :userId " +
           "GROUP BY FUNCTION('TO_CHAR', h.date, 'YYYY-MM') " +
           "ORDER BY month DESC")
    List<Object[]> findMonthlyStatsByUserId(@Param("userId") Long userId);
}
