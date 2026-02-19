package com.trailmate.service;

import com.trailmate.entity.*;
import com.trailmate.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class AdminService {

    private final UserRepository userRepository;
    private final TrailRepository trailRepository;
    private final ProductRepository productRepository;
    private final GroupHikeRepository groupHikeRepository;
    private final MessageRepository messageRepository;
    private final PartnerRepository partnerRepository;
    private final HikingHistoryRepository hikingHistoryRepository;
    private final FavoriteRepository favoriteRepository;
    private final UserPreferencesRepository userPreferencesRepository;

    public AdminService(UserRepository userRepository,
                        TrailRepository trailRepository,
                        ProductRepository productRepository,
                        GroupHikeRepository groupHikeRepository,
                        MessageRepository messageRepository,
                        PartnerRepository partnerRepository,
                        HikingHistoryRepository hikingHistoryRepository,
                        FavoriteRepository favoriteRepository,
                        UserPreferencesRepository userPreferencesRepository) {
        this.userRepository = userRepository;
        this.trailRepository = trailRepository;
        this.productRepository = productRepository;
        this.groupHikeRepository = groupHikeRepository;
        this.messageRepository = messageRepository;
        this.partnerRepository = partnerRepository;
        this.hikingHistoryRepository = hikingHistoryRepository;
        this.favoriteRepository = favoriteRepository;
        this.userPreferencesRepository = userPreferencesRepository;
    }

    public boolean isAdmin(Long userId) {
        return userRepository.findById(userId)
                .map(user -> "admin".equals(user.getRole()))
                .orElse(false);
    }

    public Map<String, Long> getStats() {
        Map<String, Long> stats = new HashMap<>();
        stats.put("users", userRepository.count());
        stats.put("trails", trailRepository.count());
        stats.put("products", productRepository.count());
        stats.put("groupHikes", groupHikeRepository.count());
        stats.put("messages", messageRepository.count());
        stats.put("partners", partnerRepository.count());
        stats.put("hikingRecords", hikingHistoryRepository.count());
        return stats;
    }

    public List<User> getAllUsers() {
        List<User> users = userRepository.findAll();
        users.forEach(u -> u.setPassword(null));
        return users;
    }

    @Transactional
    public void deleteUser(Long id) {
        userRepository.deleteById(id);
    }

    public List<Message> getAllMessages() {
        return messageRepository.findAll();
    }

    public void deleteMessage(Long id) {
        messageRepository.deleteById(id);
    }

    public List<HikingHistory> getAllHikingHistory() {
        return hikingHistoryRepository.findAll();
    }

    public User toggleUserStatus(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        user.setStatus("active".equals(user.getStatus()) ? "blocked" : "active");
        return userRepository.save(user);
    }

    public User changeUserRole(Long userId, String role) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        user.setRole(role);
        return userRepository.save(user);
    }

    public User toggleUserVerified(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        user.setVerified(!Boolean.TRUE.equals(user.getVerified()));
        return userRepository.save(user);
    }
}
