package com.trailmate.controller;

import com.trailmate.entity.HikingHistory;
import com.trailmate.entity.Message;
import com.trailmate.entity.User;
import com.trailmate.service.AdminService;
import com.trailmate.service.TrailService;
import com.trailmate.service.ProductService;
import com.trailmate.service.GroupHikeService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminController {

    private final AdminService adminService;
    private final TrailService trailService;
    private final ProductService productService;
    private final GroupHikeService groupHikeService;

    public AdminController(AdminService adminService, TrailService trailService,
                           ProductService productService, GroupHikeService groupHikeService) {
        this.adminService = adminService;
        this.trailService = trailService;
        this.productService = productService;
        this.groupHikeService = groupHikeService;
    }

    private boolean isAdmin(String adminId) {
        if (adminId == null || adminId.isBlank()) return false;
        try {
            return adminService.isAdmin(Long.parseLong(adminId));
        } catch (NumberFormatException e) {
            return false;
        }
    }

    @GetMapping("/stats")
    public ResponseEntity<?> getStats(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(adminService.getStats());
    }

    @GetMapping("/users")
    public ResponseEntity<?> getAllUsers(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(adminService.getAllUsers());
    }

    @DeleteMapping("/users/{id}")
    public ResponseEntity<?> deleteUser(@PathVariable Long id, @RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        adminService.deleteUser(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/messages")
    public ResponseEntity<?> getAllMessages(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(adminService.getAllMessages());
    }

    @DeleteMapping("/messages/{id}")
    public ResponseEntity<?> deleteMessage(@PathVariable Long id, @RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        adminService.deleteMessage(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/hiking-history")
    public ResponseEntity<?> getAllHikingHistory(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(adminService.getAllHikingHistory());
    }

    @PutMapping("/users/{id}/toggle-status")
    public ResponseEntity<?> toggleUserStatus(@PathVariable Long id, @RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        User user = adminService.toggleUserStatus(id);
        user.setPassword(null);
        return ResponseEntity.ok(user);
    }

    @GetMapping("/trails")
    public ResponseEntity<?> getAllTrails(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(trailService.getAllTrailsIncludingUnpublished());
    }

    @GetMapping("/products")
    public ResponseEntity<?> getAllProducts(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(productService.getAllProductsIncludingUnpublished());
    }

    @GetMapping("/group-hikes")
    public ResponseEntity<?> getAllGroupHikes(@RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        return ResponseEntity.ok(groupHikeService.getAllGroupHikesIncludingUnpublished());
    }

    @PutMapping("/users/{id}/toggle-verified")
    public ResponseEntity<?> toggleUserVerified(@PathVariable Long id, @RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        User user = adminService.toggleUserVerified(id);
        user.setPassword(null);
        return ResponseEntity.ok(user);
    }

    @PutMapping("/users/{id}/role")
    public ResponseEntity<?> changeUserRole(@PathVariable Long id, @RequestBody Map<String, String> body, @RequestHeader(value = "X-Admin-Id", required = false) String adminId) {
        if (!isAdmin(adminId)) return ResponseEntity.status(HttpStatus.FORBIDDEN).body(Map.of("error", "Admin access required"));
        String role = body.get("role");
        if (role == null || (!role.equals("admin") && !role.equals("user"))) {
            return ResponseEntity.badRequest().body(Map.of("error", "Role must be 'admin' or 'user'"));
        }
        User user = adminService.changeUserRole(id, role);
        user.setPassword(null);
        return ResponseEntity.ok(user);
    }
}
