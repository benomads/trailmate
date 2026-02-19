package com.trailmate.service;

import com.trailmate.entity.HikingHistory;
import com.trailmate.exception.ResourceNotFoundException;
import com.trailmate.repository.HikingHistoryRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class HikingHistoryService {

    private final HikingHistoryRepository hikingHistoryRepository;

    public HikingHistoryService(HikingHistoryRepository hikingHistoryRepository) {
        this.hikingHistoryRepository = hikingHistoryRepository;
    }

    public HikingHistory recordHike(HikingHistory hike) {
        return hikingHistoryRepository.save(hike);
    }

    public List<HikingHistory> getUserHistory(Long userId) {
        return hikingHistoryRepository.findByUserIdOrderByDateDesc(userId);
    }

    public void deleteHistory(Long id) {
        if (!hikingHistoryRepository.existsById(id)) {
            throw new ResourceNotFoundException("HikingHistory", id);
        }
        hikingHistoryRepository.deleteById(id);
    }
}
