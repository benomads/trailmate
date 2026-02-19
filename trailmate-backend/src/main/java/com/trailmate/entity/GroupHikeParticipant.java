package com.trailmate.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "group_hike_participants",
       uniqueConstraints = @UniqueConstraint(columnNames = {"group_hike_id", "user_id"}))
public class GroupHikeParticipant {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "group_hike_id", nullable = false)
    private Long groupHikeId;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "joined_at")
    private LocalDateTime joinedAt;

    public GroupHikeParticipant() {}

    public GroupHikeParticipant(Long groupHikeId, Long userId) {
        this.groupHikeId = groupHikeId;
        this.userId = userId;
    }

    @PrePersist
    protected void onCreate() {
        joinedAt = LocalDateTime.now();
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getGroupHikeId() { return groupHikeId; }
    public void setGroupHikeId(Long groupHikeId) { this.groupHikeId = groupHikeId; }

    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public LocalDateTime getJoinedAt() { return joinedAt; }
    public void setJoinedAt(LocalDateTime joinedAt) { this.joinedAt = joinedAt; }
}
