package com.example.simplelogeback.service;

import com.example.simplelogeback.PaiementResponseDTO;
import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.entity.Paiement;
import com.example.simplelogeback.repository.LocataireRepository;
import com.example.simplelogeback.repository.PaiementRepository;
import com.example.simplelogeback.utils.StatutPaiement;
import jakarta.transaction.Transactional;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class PaiementService {
    private final PaiementRepository paiementRepository;
    private final LocataireRepository locataireRepository;

    public PaiementService(PaiementRepository paiementRepository, LocataireRepository locataireRepository) {
        this.paiementRepository = paiementRepository;
        this.locataireRepository = locataireRepository;
    }


    public ResponseEntity<?> getPaiementById(String id) {
        Optional<Paiement> optionalPaiement = paiementRepository.findById(id);
        if (optionalPaiement.isPresent()) {
            return ResponseEntity.ok(optionalPaiement.get());
        }else{
            return ResponseEntity.notFound().build();
        }
    }

    public List<Paiement> getAllPaiements() {
        return paiementRepository.findAll();
    }

    public void addPaiement(Paiement paiement) {
        paiementRepository.save(paiement);
    }

    public void deletePaiement(String id) {
        paiementRepository.deleteById(id);
    }

    public void updatePaiement(Paiement paiement, String id) {
        Optional<Paiement> optionalPaiement= paiementRepository.findById(id);
        if (optionalPaiement.isPresent()) {
            Paiement paiement1 = optionalPaiement.get();
            paiement1.setLogement(paiement.getLogement());
            paiement1.setMois(paiement.getMois());
            paiement1.setStatut(paiement.getStatut());
            paiement1.setMontant(paiement.getMontant());
            paiementRepository.save(paiement1);
        }else{
            throw new RuntimeException("Paiement non trouvé");
        }
    }

    @Transactional
    public Paiement marquerCommePaye(String paiementId) {

        Paiement paiement = paiementRepository.findById(paiementId)
                .orElseThrow(() -> new RuntimeException("Paiement introuvable"));

        if (paiement.getStatut() == StatutPaiement.PAYE) {
            throw new RuntimeException("Le paiement est déjà marqué comme payé");
        }

        paiement.setStatut(StatutPaiement.PAYE);
        paiement.setMois(new Date()); // date de paiement effective

        return paiementRepository.save(paiement);
    }

    public List<PaiementResponseDTO> getAllPaiementsAvecLocataire() {

        return paiementRepository.findAll().stream().map(paiement -> {

            Logement logement = paiement.getLogement();

            Locataire locataire = locataireRepository
                    .findByLogement(logement)
                    .orElse(null);

            return new PaiementResponseDTO(
                    paiement.getId(),
                    paiement.getMois(),
                    paiement.getMontant(),
                    paiement.getStatut(),
                    logement,
                    locataire
            );

        }).toList();
    }

    public void updateStatut(String id) {
        Optional<Paiement> optionalPaiement= paiementRepository.findById(id);
        optionalPaiement.ifPresent(paiement1 -> paiement1.setStatut(paiement1.getStatut() == StatutPaiement.PAYE ? StatutPaiement.IMPAYE : StatutPaiement.PAYE));
    }
}
