package com.trailmate.service;

import com.trailmate.entity.GroupHike;
import com.trailmate.entity.GroupHikeParticipant;
import com.trailmate.exception.ResourceNotFoundException;
import com.trailmate.repository.GroupHikeParticipantRepository;
import com.trailmate.repository.GroupHikeRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class GroupHikeService {

    private final GroupHikeRepository groupHikeRepository;
    private final GroupHikeParticipantRepository participantRepository;

    public GroupHikeService(GroupHikeRepository groupHikeRepository,
                            GroupHikeParticipantRepository participantRepository) {
        this.groupHikeRepository = groupHikeRepository;
        this.participantRepository = participantRepository;
    }

    public List<GroupHike> getAllGroupHikes() {
        return groupHikeRepository.findByPublishedTrue();
    }

    public List<GroupHike> getAllGroupHikesIncludingUnpublished() {
        return groupHikeRepository.findAll();
    }

    public List<GroupHike> getUpcomingGroupHikes() {
        return groupHikeRepository.findByDateGreaterThanEqualAndPublishedTrue(LocalDate.now());
    }

    public Optional<GroupHike> getGroupHikeById(Long id) {
        return groupHikeRepository.findById(id);
    }

    public List<GroupHike> getGroupHikesByOrganizer(Long organizerId) {
        return groupHikeRepository.findByOrganizerId(organizerId);
    }

    public GroupHike createGroupHike(GroupHike groupHike) {
        return groupHikeRepository.save(groupHike);
    }

    public GroupHike updateGroupHike(Long id, GroupHike hikeDetails) {
        GroupHike hike = groupHikeRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("GroupHike", id));

        hike.setTitle(hikeDetails.getTitle());
        hike.setTrailName(hikeDetails.getTrailName());
        hike.setDate(hikeDetails.getDate());
        hike.setTime(hikeDetails.getTime());
        hike.setDifficulty(hikeDetails.getDifficulty());
        hike.setMaxParticipants(hikeDetails.getMaxParticipants());
        hike.setTags(hikeDetails.getTags());
        if (hikeDetails.getPublished() != null) {
            hike.setPublished(hikeDetails.getPublished());
        }
        return groupHikeRepository.save(hike);
    }

    public void deleteGroupHike(Long id) {
        if (!groupHikeRepository.existsById(id)) {
            throw new ResourceNotFoundException("GroupHike", id);
        }
        groupHikeRepository.deleteById(id);
    }

    @Transactional
    public GroupHike joinGroupHike(Long id, Long userId) {
        GroupHike hike = groupHikeRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("GroupHike", id));

        if (userId != null && participantRepository.existsByGroupHikeIdAndUserId(id, userId)) {
            throw new RuntimeException("User already joined this group hike");
        }

        if (hike.getCurrentParticipants() == null) {
            hike.setCurrentParticipants(0);
        }
        if (hike.getMaxParticipants() == null || hike.getCurrentParticipants() < hike.getMaxParticipants()) {
            hike.setCurrentParticipants(hike.getCurrentParticipants() + 1);
            if (userId != null) {
                participantRepository.save(new GroupHikeParticipant(id, userId));
            }
            return groupHikeRepository.save(hike);
        } else {
            throw new RuntimeException("Group hike is full");
        }
    }

    @Transactional
    public GroupHike leaveGroupHike(Long id, Long userId) {
        GroupHike hike = groupHikeRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("GroupHike", id));

        if (!participantRepository.existsByGroupHikeIdAndUserId(id, userId)) {
            throw new RuntimeException("User is not a participant of this group hike");
        }

        participantRepository.deleteByGroupHikeIdAndUserId(id, userId);

        if (hike.getCurrentParticipants() != null && hike.getCurrentParticipants() > 0) {
            hike.setCurrentParticipants(hike.getCurrentParticipants() - 1);
        }
        return groupHikeRepository.save(hike);
    }

    public List<GroupHikeParticipant> getParticipants(Long groupHikeId) {
        return participantRepository.findByGroupHikeId(groupHikeId);
    }
}
