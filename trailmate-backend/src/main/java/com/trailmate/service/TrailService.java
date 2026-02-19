package com.trailmate.service;

import com.trailmate.entity.Trail;
import com.trailmate.exception.ResourceNotFoundException;
import com.trailmate.repository.TrailRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class TrailService {

    private final TrailRepository trailRepository;

    public TrailService(TrailRepository trailRepository) {
        this.trailRepository = trailRepository;
    }

    public List<Trail> getAllTrails() {
        return trailRepository.findByPublishedTrue();
    }

    public List<Trail> getAllTrailsIncludingUnpublished() {
        return trailRepository.findAll();
    }

    public Optional<Trail> getTrailById(Long id) {
        return trailRepository.findById(id);
    }

    public List<Trail> getTrailsByDifficulty(String difficulty) {
        return trailRepository.findByDifficultyAndPublishedTrue(difficulty);
    }

    public List<Trail> searchTrailsByName(String name) {
        return trailRepository.findByNameContainingIgnoreCaseAndPublishedTrue(name);
    }

    public List<Trail> searchTrailsByLocation(String location) {
        return trailRepository.findByLocationContainingIgnoreCaseAndPublishedTrue(location);
    }

    public Trail createTrail(Trail trail) {
        return trailRepository.save(trail);
    }

    public Trail updateTrail(Long id, Trail trailDetails) {
        Trail trail = trailRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Trail", id));

        trail.setName(trailDetails.getName());
        trail.setLocation(trailDetails.getLocation());
        trail.setDifficulty(trailDetails.getDifficulty());
        trail.setDistance(trailDetails.getDistance());
        trail.setDuration(trailDetails.getDuration());
        trail.setRating(trailDetails.getRating());
        trail.setDescription(trailDetails.getDescription());
        trail.setTags(trailDetails.getTags());
        trail.setImageUrl(trailDetails.getImageUrl());
        trail.setLatitude(trailDetails.getLatitude());
        trail.setLongitude(trailDetails.getLongitude());
        if (trailDetails.getPublished() != null) {
            trail.setPublished(trailDetails.getPublished());
        }
        return trailRepository.save(trail);
    }

    public void deleteTrail(Long id) {
        if (!trailRepository.existsById(id)) {
            throw new ResourceNotFoundException("Trail", id);
        }
        trailRepository.deleteById(id);
    }
}
