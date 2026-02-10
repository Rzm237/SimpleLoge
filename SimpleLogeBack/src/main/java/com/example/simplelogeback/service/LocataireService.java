package com.example.simplelogeback.service;

import com.example.simplelogeback.LocataireRequestDTO;
import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.entity.Paiement;
import com.example.simplelogeback.repository.LocataireRepository;
import com.example.simplelogeback.repository.LogementRepository;
import com.example.simplelogeback.repository.PaiementRepository;
import com.example.simplelogeback.utils.Statut;
import com.example.simplelogeback.utils.StatutPaiement;
import jakarta.transaction.Transactional;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class LocataireService {

    private final LocataireRepository locataireRepository;
    private final LogementRepository logementRepository;
    private final PaiementRepository paiementRepository;

    public LocataireService(LocataireRepository locataireRepository, LogementRepository logementRepository, PaiementRepository paiementRepository) {
        this.locataireRepository = locataireRepository;
        this.logementRepository = logementRepository;
        this.paiementRepository = paiementRepository;
    }

    public ResponseEntity<?> getLocataireById(String id) {
        Optional<Locataire> optionalLocataire= locataireRepository.findById(id);
        if (optionalLocataire.isPresent()) {
            return ResponseEntity.ok(optionalLocataire.get());
        }else{
            return ResponseEntity.notFound().build();
        }
    }

    public List<Locataire> getAllLocataire() {
        return locataireRepository.findAll();
    }

    @Transactional
    public Locataire creerLocataireAvecPaiement(LocataireRequestDTO dto) {

        // 1️⃣ Récupérer le logement
        Logement logement = logementRepository.findById(dto.getLogementId())
                .orElseThrow(() -> new RuntimeException("Logement introuvable"));

        // 2️⃣ Créer le locataire
        Locataire locataire = new Locataire();
        locataire.setNom(dto.getNom());
        locataire.setTelephone(dto.getTelephone());
        locataire.setLogement(logement);

        locataireRepository.save(locataire);

        // 3️⃣ Créer le paiement (IMPAYÉ par défaut)
        Paiement paiement = new Paiement();
        paiement.setLogement(logement);
        paiement.setMontant(logement.getLoyer());
        paiement.setMois(new Date());
        paiement.setStatut(StatutPaiement.IMPAYE);

        paiementRepository.save(paiement);

        // 4️⃣ Mettre le logement OCCUPÉ
        logement.setStatut(Statut.OCCUPE);

        return locataire;
    }



    public void deleteLocataire(String id) {
        locataireRepository.deleteById(id);
    }

    public void updateLocataire(Locataire locataire, String id) {
        Optional<Locataire> optionalLocataire= locataireRepository.findById(id);
        if (optionalLocataire.isPresent()) {
            Locataire locataire1 = optionalLocataire.get();
            locataire1.setNom(locataire.getNom());
            locataire1.setLogement(locataire.getLogement());
            locataire1.setTelephone(locataire.getTelephone());
            locataireRepository.save(locataire1);
        }else{
            throw new RuntimeException("Locataire non trouvé");
        }
    }
}
