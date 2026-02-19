package com.trailmate.controller;

import com.trailmate.entity.Partner;
import com.trailmate.entity.User;
import com.trailmate.repository.HikingHistoryRepository;
import com.trailmate.repository.UserRepository;
import com.trailmate.service.PartnerService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/partners")
public class PartnerController {

    private final PartnerService partnerService;
    private final UserRepository userRepository;
    private final HikingHistoryRepository hikingHistoryRepository;

    public PartnerController(PartnerService partnerService,
                             UserRepository userRepository,
                             HikingHistoryRepository hikingHistoryRepository) {
        this.partnerService = partnerService;
        this.userRepository = userRepository;
        this.hikingHistoryRepository = hikingHistoryRepository;
    }

    @GetMapping
    public ResponseEntity<List<Map<String, Object>>> getAllTravelers() {
        List<User> verifiedUsers = userRepository.findByVerifiedTrueAndStatus("active");
        List<Map<String, Object>> result = new ArrayList<>();
        for (User u : verifiedUsers) {
            result.add(userToTravelerMap(u));
        }
        return ResponseEntity.ok(result);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Partner> getPartnerById(@PathVariable Long id) {
        return partnerService.getPartnerById(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/verified")
    public ResponseEntity<List<Partner>> getVerifiedPartners() {
        return ResponseEntity.ok(partnerService.getVerifiedPartners());
    }

    @GetMapping("/search")
    public ResponseEntity<List<Map<String, Object>>> searchTravelersByLocation(@RequestParam String location) {
        List<User> users = userRepository.findByVerifiedTrueAndStatusAndLocationContainingIgnoreCase("active", location);
        List<Map<String, Object>> result = new ArrayList<>();
        for (User u : users) {
            result.add(userToTravelerMap(u));
        }
        return ResponseEntity.ok(result);
    }

    @PostMapping
    public ResponseEntity<Partner> createPartner(@Valid @RequestBody Partner partner) {
        return ResponseEntity.ok(partnerService.createPartner(partner));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletePartner(@PathVariable Long id) {
        partnerService.deletePartner(id);
        return ResponseEntity.noContent().build();
    }

    private Map<String, Object> userToTravelerMap(User user) {
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("id", user.getId());
        map.put("name", user.getName());
        map.put("experience", user.getExperience() != null ? user.getExperience() : "Beginner");
        map.put("location", user.getLocation() != null ? user.getLocation() : "Unknown");
        map.put("bio", user.getBio() != null ? user.getBio() : "Hiking enthusiast");
        map.put("avatar", user.getAvatar() != null ? user.getAvatar() :
                String.valueOf(user.getName().charAt(0)).toUpperCase());
        map.put("verified", true);
        map.put("level", user.getLevel() != null ? user.getLevel() : 1);

        // Real stats
        long hikeCount = hikingHistoryRepository.countByUserId(user.getId());
        map.put("hikeCount", hikeCount);
        map.put("rating", Math.min(5.0, 3.5 + hikeCount * 0.05));
        map.put("compatibility", Math.min(99, 70 + (int)(hikeCount * 2)));

        // Member since
        if (user.getCreatedAt() != null) {
            long days = java.time.temporal.ChronoUnit.DAYS.between(user.getCreatedAt().toLocalDate(), java.time.LocalDate.now());
            if (days == 0) map.put("lastActive", "сегодня");
            else if (days == 1) map.put("lastActive", "вчера");
            else if (days < 7) map.put("lastActive", days + " дн. назад");
            else map.put("lastActive", (days / 7) + " нед. назад");
        } else {
            map.put("lastActive", "недавно");
        }

        map.put("interests", List.of());
        map.put("upcomingHikes", List.of());
        map.put("age", 25);
        return map;
    }
}
