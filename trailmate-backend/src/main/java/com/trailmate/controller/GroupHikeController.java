package com.trailmate.controller;

import com.trailmate.entity.GroupHike;
import com.trailmate.entity.GroupHikeParticipant;
import com.trailmate.service.GroupHikeService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/group-hikes")
public class GroupHikeController {

    private final GroupHikeService groupHikeService;

    public GroupHikeController(GroupHikeService groupHikeService) {
        this.groupHikeService = groupHikeService;
    }

    @GetMapping
    public ResponseEntity<List<GroupHike>> getAllGroupHikes() {
        return ResponseEntity.ok(groupHikeService.getAllGroupHikes());
    }

    @GetMapping("/upcoming")
    public ResponseEntity<List<GroupHike>> getUpcomingGroupHikes() {
        return ResponseEntity.ok(groupHikeService.getUpcomingGroupHikes());
    }

    @GetMapping("/{id}")
    public ResponseEntity<GroupHike> getGroupHikeById(@PathVariable Long id) {
        return groupHikeService.getGroupHikeById(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/organizer/{organizerId}")
    public ResponseEntity<List<GroupHike>> getGroupHikesByOrganizer(@PathVariable Long organizerId) {
        return ResponseEntity.ok(groupHikeService.getGroupHikesByOrganizer(organizerId));
    }

    @PostMapping
    public ResponseEntity<GroupHike> createGroupHike(@Valid @RequestBody GroupHike groupHike) {
        return ResponseEntity.ok(groupHikeService.createGroupHike(groupHike));
    }

    @PutMapping("/{id}")
    public ResponseEntity<GroupHike> updateGroupHike(@PathVariable Long id, @Valid @RequestBody GroupHike groupHike) {
        return ResponseEntity.ok(groupHikeService.updateGroupHike(id, groupHike));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteGroupHike(@PathVariable Long id) {
        groupHikeService.deleteGroupHike(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/join")
    public ResponseEntity<GroupHike> joinGroupHike(
            @PathVariable Long id,
            @RequestParam(required = false) Long userId) {
        try {
            return ResponseEntity.ok(groupHikeService.joinGroupHike(id, userId));
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    @PostMapping("/{id}/leave")
    public ResponseEntity<GroupHike> leaveGroupHike(
            @PathVariable Long id,
            @RequestParam Long userId) {
        try {
            return ResponseEntity.ok(groupHikeService.leaveGroupHike(id, userId));
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    @GetMapping("/{id}/participants")
    public ResponseEntity<List<GroupHikeParticipant>> getParticipants(@PathVariable Long id) {
        return ResponseEntity.ok(groupHikeService.getParticipants(id));
    }
}
