package com.trailmate.service;

import com.trailmate.entity.UserPreferences;
import com.trailmate.repository.UserPreferencesRepository;
import org.springframework.stereotype.Service;

@Service
public class UserPreferencesService {

    private final UserPreferencesRepository userPreferencesRepository;

    public UserPreferencesService(UserPreferencesRepository userPreferencesRepository) {
        this.userPreferencesRepository = userPreferencesRepository;
    }

    public UserPreferences getPreferences(Long userId) {
        return userPreferencesRepository.findByUserId(userId)
                .orElseGet(() -> {
                    UserPreferences defaults = new UserPreferences(userId);
                    return userPreferencesRepository.save(defaults);
                });
    }

    public UserPreferences updatePreferences(Long userId, UserPreferences updates) {
        UserPreferences prefs = getPreferences(userId);

        if (updates.getDistanceUnit() != null) prefs.setDistanceUnit(updates.getDistanceUnit());
        if (updates.getLanguage() != null) prefs.setLanguage(updates.getLanguage());
        if (updates.getDarkMode() != null) prefs.setDarkMode(updates.getDarkMode());
        if (updates.getNotificationsEnabled() != null) prefs.setNotificationsEnabled(updates.getNotificationsEnabled());
        if (updates.getLocationEnabled() != null) prefs.setLocationEnabled(updates.getLocationEnabled());

        return userPreferencesRepository.save(prefs);
    }
}
