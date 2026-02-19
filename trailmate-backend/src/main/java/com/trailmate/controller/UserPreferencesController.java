package com.trailmate.controller;

import com.trailmate.entity.UserPreferences;
import com.trailmate.service.UserPreferencesService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/settings")
public class UserPreferencesController {

    private final UserPreferencesService userPreferencesService;

    public UserPreferencesController(UserPreferencesService userPreferencesService) {
        this.userPreferencesService = userPreferencesService;
    }

    @GetMapping("/{userId}")
    public ResponseEntity<UserPreferences> getSettings(@PathVariable Long userId) {
        return ResponseEntity.ok(userPreferencesService.getPreferences(userId));
    }

    @PutMapping("/{userId}")
    public ResponseEntity<UserPreferences> updateSettings(
            @PathVariable Long userId,
            @RequestBody UserPreferences preferences) {
        return ResponseEntity.ok(userPreferencesService.updatePreferences(userId, preferences));
    }
}
