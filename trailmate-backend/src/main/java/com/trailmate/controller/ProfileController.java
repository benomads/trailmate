package com.trailmate.controller;

import com.trailmate.dto.UpdateProfileRequest;
import com.trailmate.dto.UserProfileDTO;
import com.trailmate.entity.HikingHistory;
import com.trailmate.entity.User;
import com.trailmate.repository.FavoriteRepository;
import com.trailmate.repository.GroupHikeParticipantRepository;
import com.trailmate.repository.HikingHistoryRepository;
import com.trailmate.service.UserService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/profile")
public class ProfileController {

    private final UserService userService;
    private final HikingHistoryRepository hikingHistoryRepository;
    private final FavoriteRepository favoriteRepository;
    private final GroupHikeParticipantRepository groupHikeParticipantRepository;

    public ProfileController(UserService userService,
                             HikingHistoryRepository hikingHistoryRepository,
                             FavoriteRepository favoriteRepository,
                             GroupHikeParticipantRepository groupHikeParticipantRepository) {
        this.userService = userService;
        this.hikingHistoryRepository = hikingHistoryRepository;
        this.favoriteRepository = favoriteRepository;
        this.groupHikeParticipantRepository = groupHikeParticipantRepository;
    }

    @GetMapping("/{userId}")
    public ResponseEntity<UserProfileDTO> getProfile(@PathVariable Long userId) {
        return userService.getUserById(userId)
                .map(user -> ResponseEntity.ok(buildUserProfile(user)))
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/email/{email}")
    public ResponseEntity<UserProfileDTO> getProfileByEmail(@PathVariable String email) {
        return userService.getUserByEmail(email)
                .map(user -> ResponseEntity.ok(buildUserProfile(user)))
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/{userId}")
    public ResponseEntity<UserProfileDTO> updateProfile(
            @PathVariable Long userId,
            @RequestBody UpdateProfileRequest request) {
        try {
            User updatedUser = userService.updateUser(
                    userId,
                    request.getName(),
                    request.getExperience(),
                    request.getLocation(),
                    request.getBio(),
                    request.getAvatar()
            );
            return ResponseEntity.ok(buildUserProfile(updatedUser));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @GetMapping("/{userId}/monthly-stats")
    public ResponseEntity<?> getMonthlyStats(@PathVariable Long userId) {
        List<Object[]> raw = hikingHistoryRepository.findMonthlyStatsByUserId(userId);
        List<Map<String, Object>> result = new ArrayList<>();

        // Take last 6 months
        int limit = Math.min(raw.size(), 6);
        for (int i = 0; i < limit; i++) {
            Object[] row = raw.get(i);
            Map<String, Object> entry = new LinkedHashMap<>();
            entry.put("month", row[0]);
            entry.put("hikes", ((Number) row[1]).intValue());
            entry.put("elevation", ((Number) row[2]).intValue());
            result.add(entry);
        }

        // Reverse so oldest is first
        Collections.reverse(result);

        // Calculate cumulative distance from hiking history per month
        List<HikingHistory> allHikes = hikingHistoryRepository.findByUserIdOrderByDateDesc(userId);
        Map<String, Double> distanceByMonth = new LinkedHashMap<>();
        for (HikingHistory h : allHikes) {
            String month = h.getDate().format(DateTimeFormatter.ofPattern("yyyy-MM"));
            double dist = 0;
            if (h.getDistance() != null) {
                try {
                    dist = Double.parseDouble(h.getDistance().replaceAll("[^0-9.]", ""));
                } catch (NumberFormatException ignored) {}
            }
            distanceByMonth.merge(month, dist, Double::sum);
        }

        for (Map<String, Object> entry : result) {
            String month = (String) entry.get("month");
            entry.put("distance", distanceByMonth.getOrDefault(month, 0.0));
        }

        return ResponseEntity.ok(result);
    }

    private UserProfileDTO buildUserProfile(User user) {
        UserProfileDTO profile = new UserProfileDTO();
        profile.setId(user.getId());
        profile.setName(user.getName());
        profile.setExperience(user.getExperience() != null ? user.getExperience() : "Beginner");
        profile.setLevel(user.getLevel() != null ? user.getLevel() : 1);
        profile.setLocation(user.getLocation() != null ? user.getLocation() : "Unknown");
        profile.setBio(user.getBio() != null ? user.getBio() : "Hiking enthusiast");
        profile.setAvatar(user.getAvatar() != null ? user.getAvatar() :
                String.valueOf(user.getName().charAt(0)).toUpperCase());

        if (user.getCreatedAt() != null) {
            profile.setMemberSince(user.getCreatedAt().format(DateTimeFormatter.ofPattern("MMMM yyyy")));
        } else {
            profile.setMemberSince("2024");
        }

        // Real stats from hiking history
        List<HikingHistory> allHikes = hikingHistoryRepository.findByUserIdOrderByDateDesc(user.getId());
        int totalHikes = allHikes.size();
        double totalDistance = 0.0;
        int totalElevation = 0;

        for (HikingHistory h : allHikes) {
            if (h.getDistance() != null) {
                try {
                    String numPart = h.getDistance().replaceAll("[^0-9.]", "");
                    totalDistance += Double.parseDouble(numPart);
                } catch (NumberFormatException ignored) {}
            }
            if (h.getElevation() != null) {
                totalElevation += h.getElevation();
            }
        }

        long hikingDays = hikingHistoryRepository.countDistinctDatesByUserId(user.getId());
        UserProfileDTO.StatsDTO stats = new UserProfileDTO.StatsDTO(totalHikes, totalDistance, totalElevation, (int) hikingDays);
        profile.setStats(stats);

        // Goals with real current values
        List<UserProfileDTO.GoalDTO> goals = new ArrayList<>();
        goals.add(new UserProfileDTO.GoalDTO("Complete 50 hikes", totalHikes, 50));
        goals.add(new UserProfileDTO.GoalDTO("Hike 500 km total", (int) totalDistance, 500));
        goals.add(new UserProfileDTO.GoalDTO("Reach level 10", user.getLevel() != null ? user.getLevel() : 1, 10));
        profile.setGoals(goals);

        // Recent hikes from history (last 5)
        List<HikingHistory> recentHikesList = allHikes.stream().limit(5).collect(Collectors.toList());
        List<UserProfileDTO.RecentHikeDTO> recentHikes = new ArrayList<>();
        DateTimeFormatter hikeFormatter = DateTimeFormatter.ofPattern("MMM d, yyyy");
        for (HikingHistory h : recentHikesList) {
            UserProfileDTO.RecentHikeDTO dto = new UserProfileDTO.RecentHikeDTO();
            dto.setName(h.getTrailName());
            dto.setDate(h.getDate().format(hikeFormatter));
            dto.setDistance(h.getDistance() != null ? h.getDistance() : "0 km");
            dto.setDuration(h.getDuration() != null ? h.getDuration() : "0h");
            dto.setElevation(h.getElevation() != null ? h.getElevation() : 0);
            dto.setPhotos(h.getPhotos() != null ? h.getPhotos() : 0);
            dto.setPartners(Collections.emptyList());
            recentHikes.add(dto);
        }
        profile.setRecentHikes(recentHikes);

        // Achievements calculated from real stats
        List<UserProfileDTO.AchievementDTO> achievements = new ArrayList<>();
        achievements.add(new UserProfileDTO.AchievementDTO("Peak Master", "mountain",
                totalHikes >= 25 ? 3 : totalHikes >= 10 ? 2 : totalHikes >= 5 ? 1 : 0,
                totalHikes >= 5));
        achievements.add(new UserProfileDTO.AchievementDTO("Nature Lover", "leaf",
                totalDistance >= 200 ? 3 : totalDistance >= 100 ? 2 : totalDistance >= 25 ? 1 : 0,
                totalDistance >= 25));
        achievements.add(new UserProfileDTO.AchievementDTO("Trail Guardian", "shield",
                hikingDays >= 30 ? 3 : hikingDays >= 15 ? 2 : hikingDays >= 5 ? 1 : 0,
                hikingDays >= 5));
        long groupHikeCount = groupHikeParticipantRepository.countByUserId(user.getId());
        achievements.add(new UserProfileDTO.AchievementDTO("Social Hiker", "users",
                groupHikeCount >= 15 ? 3 : groupHikeCount >= 5 ? 2 : groupHikeCount >= 1 ? 1 : 0,
                groupHikeCount >= 1));
        int totalPhotos = allHikes.stream().mapToInt(h -> h.getPhotos() != null ? h.getPhotos() : 0).sum();
        achievements.add(new UserProfileDTO.AchievementDTO("Photographer", "camera",
                totalPhotos >= 100 ? 3 : totalPhotos >= 50 ? 2 : totalPhotos >= 10 ? 1 : 0,
                totalPhotos >= 10));
        long uniqueTrails = allHikes.stream().map(HikingHistory::getTrailName).distinct().count();
        achievements.add(new UserProfileDTO.AchievementDTO("Explorer", "flag",
                uniqueTrails >= 20 ? 3 : uniqueTrails >= 10 ? 2 : uniqueTrails >= 5 ? 1 : 0,
                uniqueTrails >= 5));
        achievements.add(new UserProfileDTO.AchievementDTO("Early Bird", "sunrise",
                totalElevation >= 5000 ? 3 : totalElevation >= 2000 ? 2 : totalElevation >= 500 ? 1 : 0,
                totalElevation >= 500));
        profile.setAchievements(achievements);

        // Favorite trail from most visited
        List<Object[]> trailVisits = hikingHistoryRepository.findTrailVisitCountsByUserId(user.getId());
        if (!trailVisits.isEmpty()) {
            Object[] top = trailVisits.get(0);
            profile.setFavoriteTrail((String) top[0]);
            profile.setFavoriteTrailVisits(((Long) top[1]).intValue());
        } else {
            profile.setFavoriteTrail("None yet");
            profile.setFavoriteTrailVisits(0);
        }

        return profile;
    }
}
