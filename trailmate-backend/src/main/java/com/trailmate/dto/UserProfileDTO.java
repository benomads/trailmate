package com.trailmate.dto;

import java.util.List;

public class UserProfileDTO {
    private Long id;
    private String name;
    private String experience;
    private Integer level;
    private String location;
    private String memberSince;
    private String bio;
    private String avatar;
    private StatsDTO stats;
    private List<GoalDTO> goals;
    private List<RecentHikeDTO> recentHikes;
    private List<AchievementDTO> achievements;
    private String favoriteTrail;
    private Integer favoriteTrailVisits;

    public static class StatsDTO {
        private Integer totalHikes;
        private Double totalDistance;
        private Integer totalElevation;
        private Integer hikingDays;

        public StatsDTO() {}

        public StatsDTO(Integer totalHikes, Double totalDistance, Integer totalElevation, Integer hikingDays) {
            this.totalHikes = totalHikes;
            this.totalDistance = totalDistance;
            this.totalElevation = totalElevation;
            this.hikingDays = hikingDays;
        }

        public Integer getTotalHikes() { return totalHikes; }
        public void setTotalHikes(Integer totalHikes) { this.totalHikes = totalHikes; }
        public Double getTotalDistance() { return totalDistance; }
        public void setTotalDistance(Double totalDistance) { this.totalDistance = totalDistance; }
        public Integer getTotalElevation() { return totalElevation; }
        public void setTotalElevation(Integer totalElevation) { this.totalElevation = totalElevation; }
        public Integer getHikingDays() { return hikingDays; }
        public void setHikingDays(Integer hikingDays) { this.hikingDays = hikingDays; }
    }

    public static class GoalDTO {
        private String title;
        private Integer current;
        private Integer target;

        public GoalDTO() {}

        public GoalDTO(String title, Integer current, Integer target) {
            this.title = title;
            this.current = current;
            this.target = target;
        }

        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }
        public Integer getCurrent() { return current; }
        public void setCurrent(Integer current) { this.current = current; }
        public Integer getTarget() { return target; }
        public void setTarget(Integer target) { this.target = target; }
    }

    public static class RecentHikeDTO {
        private String name;
        private String date;
        private String distance;
        private String duration;
        private Integer elevation;
        private Integer photos;
        private List<String> partners;

        public RecentHikeDTO() {}

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        public String getDate() { return date; }
        public void setDate(String date) { this.date = date; }
        public String getDistance() { return distance; }
        public void setDistance(String distance) { this.distance = distance; }
        public String getDuration() { return duration; }
        public void setDuration(String duration) { this.duration = duration; }
        public Integer getElevation() { return elevation; }
        public void setElevation(Integer elevation) { this.elevation = elevation; }
        public Integer getPhotos() { return photos; }
        public void setPhotos(Integer photos) { this.photos = photos; }
        public List<String> getPartners() { return partners; }
        public void setPartners(List<String> partners) { this.partners = partners; }
    }

    public static class AchievementDTO {
        private String name;
        private String icon;
        private Integer level;
        private Boolean earned;

        public AchievementDTO() {}

        public AchievementDTO(String name, String icon, Integer level, Boolean earned) {
            this.name = name;
            this.icon = icon;
            this.level = level;
            this.earned = earned;
        }

        public String getName() { return name; }
        public void setName(String name) { this.name = name; }
        public String getIcon() { return icon; }
        public void setIcon(String icon) { this.icon = icon; }
        public Integer getLevel() { return level; }
        public void setLevel(Integer level) { this.level = level; }
        public Boolean getEarned() { return earned; }
        public void setEarned(Boolean earned) { this.earned = earned; }
    }

    public UserProfileDTO() {}

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }

    public Integer getLevel() { return level; }
    public void setLevel(Integer level) { this.level = level; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getMemberSince() { return memberSince; }
    public void setMemberSince(String memberSince) { this.memberSince = memberSince; }

    public String getBio() { return bio; }
    public void setBio(String bio) { this.bio = bio; }

    public String getAvatar() { return avatar; }
    public void setAvatar(String avatar) { this.avatar = avatar; }

    public StatsDTO getStats() { return stats; }
    public void setStats(StatsDTO stats) { this.stats = stats; }

    public List<GoalDTO> getGoals() { return goals; }
    public void setGoals(List<GoalDTO> goals) { this.goals = goals; }

    public List<RecentHikeDTO> getRecentHikes() { return recentHikes; }
    public void setRecentHikes(List<RecentHikeDTO> recentHikes) { this.recentHikes = recentHikes; }

    public List<AchievementDTO> getAchievements() { return achievements; }
    public void setAchievements(List<AchievementDTO> achievements) { this.achievements = achievements; }

    public String getFavoriteTrail() { return favoriteTrail; }
    public void setFavoriteTrail(String favoriteTrail) { this.favoriteTrail = favoriteTrail; }

    public Integer getFavoriteTrailVisits() { return favoriteTrailVisits; }
    public void setFavoriteTrailVisits(Integer favoriteTrailVisits) { this.favoriteTrailVisits = favoriteTrailVisits; }
}
