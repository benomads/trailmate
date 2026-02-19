package com.trailmate.entity;

import jakarta.persistence.*;

import java.util.List;

@Entity
@Table(name = "partners")
public class Partner {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    private String experience;
    private String location;
    private Double distance;
    private String avatar;

    @Column(name = "shared_trails")
    private Integer sharedTrails;

    @Column(name = "mutual_friends")
    private Integer mutualFriends;

    @Column(name = "preferred_difficulty")
    private String preferredDifficulty;

    private Boolean verified;

    @ElementCollection
    @CollectionTable(name = "partner_interests", joinColumns = @JoinColumn(name = "partner_id"))
    @Column(name = "interest")
    private List<String> interests;

    public Partner() {}

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public Double getDistance() { return distance; }
    public void setDistance(Double distance) { this.distance = distance; }

    public String getAvatar() { return avatar; }
    public void setAvatar(String avatar) { this.avatar = avatar; }

    public Integer getSharedTrails() { return sharedTrails; }
    public void setSharedTrails(Integer sharedTrails) { this.sharedTrails = sharedTrails; }

    public Integer getMutualFriends() { return mutualFriends; }
    public void setMutualFriends(Integer mutualFriends) { this.mutualFriends = mutualFriends; }

    public String getPreferredDifficulty() { return preferredDifficulty; }
    public void setPreferredDifficulty(String preferredDifficulty) { this.preferredDifficulty = preferredDifficulty; }

    public Boolean getVerified() { return verified; }
    public void setVerified(Boolean verified) { this.verified = verified; }

    public List<String> getInterests() { return interests; }
    public void setInterests(List<String> interests) { this.interests = interests; }
}
