package com.example.simplelogeback.service;

import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.repository.LogementRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class LogementService {

    private final LogementRepository logementRepository;

    public LogementService(LogementRepository logementRepository) {
        this.logementRepository = logementRepository;
    }


    public ResponseEntity<?> getLogementById(String id) {
        Optional<Logement> optionalLogement = logementRepository.findById(id);
        if (optionalLogement.isPresent()) {
            return ResponseEntity.ok(optionalLogement.get());
        }else{
            return ResponseEntity.notFound().build();
        }
    }

    public List<Logement> getAllLogements() {
        return logementRepository.findAll();
    }

    public void addLogement(Logement logement) {
        logementRepository.save(logement);
    }

    public void deleteLogement(String id) {
        logementRepository.deleteById(id);
    }

    public void updateLogement(Logement logement, String id) {
        Optional<Logement> optionalLogement= logementRepository.findById(id);
        if (optionalLogement.isPresent()) {
            Logement logement1 = optionalLogement.get();
            logement1.setAdresse(logement.getAdresse());
            logement1.setCode(logement.getCode());
            logement1.setStatut(logement.getStatut());
            logement1.setLoyer(logement.getLoyer());
            logementRepository.save(logement1);
        }else{
            throw new RuntimeException("Logement non trouvé");
        }
    }
}
