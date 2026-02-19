package com.trailmate.controller;

import com.trailmate.entity.HikingHistory;
import com.trailmate.service.HikingHistoryService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/hiking-history")
public class HikingHistoryController {

    private final HikingHistoryService hikingHistoryService;

    public HikingHistoryController(HikingHistoryService hikingHistoryService) {
        this.hikingHistoryService = hikingHistoryService;
    }

    @PostMapping
    public ResponseEntity<HikingHistory> recordHike(@RequestBody HikingHistory hike) {
        return ResponseEntity.ok(hikingHistoryService.recordHike(hike));
    }

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<HikingHistory>> getUserHistory(@PathVariable Long userId) {
        return ResponseEntity.ok(hikingHistoryService.getUserHistory(userId));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteHistory(@PathVariable Long id) {
        hikingHistoryService.deleteHistory(id);
        return ResponseEntity.noContent().build();
    }
}
