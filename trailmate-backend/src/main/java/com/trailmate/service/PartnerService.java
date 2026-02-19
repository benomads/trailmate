package com.trailmate.service;

import com.trailmate.entity.Partner;
import com.trailmate.exception.ResourceNotFoundException;
import com.trailmate.repository.PartnerRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PartnerService {

    private final PartnerRepository partnerRepository;

    public PartnerService(PartnerRepository partnerRepository) {
        this.partnerRepository = partnerRepository;
    }

    public List<Partner> getAllPartners() {
        return partnerRepository.findAll();
    }

    public Optional<Partner> getPartnerById(Long id) {
        return partnerRepository.findById(id);
    }

    public List<Partner> getVerifiedPartners() {
        return partnerRepository.findByVerifiedTrue();
    }

    public List<Partner> searchPartnersByLocation(String location) {
        return partnerRepository.findByLocationContainingIgnoreCase(location);
    }

    public Partner createPartner(Partner partner) {
        return partnerRepository.save(partner);
    }

    public void deletePartner(Long id) {
        if (!partnerRepository.existsById(id)) {
            throw new ResourceNotFoundException("Partner", id);
        }
        partnerRepository.deleteById(id);
    }
}
