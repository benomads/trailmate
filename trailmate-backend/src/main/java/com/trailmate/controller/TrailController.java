package com.trailmate.controller;

import com.trailmate.entity.Trail;
import com.trailmate.service.TrailService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/trails")
public class TrailController {

    private final TrailService trailService;

    public TrailController(TrailService trailService) {
        this.trailService = trailService;
    }

    @GetMapping
    public ResponseEntity<List<Trail>> getAllTrails() {
        return ResponseEntity.ok(trailService.getAllTrails());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Trail> getTrailById(@PathVariable Long id) {
        return trailService.getTrailById(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/difficulty/{difficulty}")
    public ResponseEntity<List<Trail>> getTrailsByDifficulty(@PathVariable String difficulty) {
        return ResponseEntity.ok(trailService.getTrailsByDifficulty(difficulty));
    }

    @GetMapping("/search")
    public ResponseEntity<List<Trail>> searchTrails(
            @RequestParam(required = false) String name,
            @RequestParam(required = false) String location) {

        if (name != null && !name.isEmpty()) {
            return ResponseEntity.ok(trailService.searchTrailsByName(name));
        } else if (location != null && !location.isEmpty()) {
            return ResponseEntity.ok(trailService.searchTrailsByLocation(location));
        }

        return ResponseEntity.ok(trailService.getAllTrails());
    }

    @PostMapping
    public ResponseEntity<Trail> createTrail(@Valid @RequestBody Trail trail) {
        return ResponseEntity.ok(trailService.createTrail(trail));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Trail> updateTrail(@PathVariable Long id, @Valid @RequestBody Trail trail) {
        return ResponseEntity.ok(trailService.updateTrail(id, trail));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteTrail(@PathVariable Long id) {
        trailService.deleteTrail(id);
        return ResponseEntity.noContent().build();
    }
}
