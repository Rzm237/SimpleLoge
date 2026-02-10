package com.example.simplelogeback.controller;

import com.example.simplelogeback.PaiementResponseDTO;
import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.entity.Paiement;
import com.example.simplelogeback.service.PaiementService;
import com.example.simplelogeback.utils.StatutPaiement;
import lombok.Data;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@RestController
@RequestMapping("api/paiement")
public class PaiementController {

    private PaiementService paiementService;

    public PaiementController(PaiementService paiementService) {
        this.paiementService = paiementService;
    }

    @GetMapping(path = "{id}")
    public ResponseEntity<?> getPaiement(@PathVariable String id) {
        return paiementService.getPaiementById(id);
    }

    @GetMapping
    public ResponseEntity<List<PaiementResponseDTO>> getAllPaiements() {
        return ResponseEntity.ok(
                paiementService.getAllPaiementsAvecLocataire()
        );
    }

    @PostMapping
    public void addPaiement(Paiement paiement) {
        paiementService.addPaiement(paiement);
    }

    @PutMapping(path = "{id}")
    public void updatePaiement(@RequestBody Paiement paiement, @PathVariable String id) {
        paiementService.updatePaiement(paiement,id);
    }

    @DeleteMapping("{id}")
    public void deletePaiement(String id) {
        paiementService.deletePaiement(id);
    }

    @PutMapping("/{id}/payer")
    public ResponseEntity<Paiement> marquerPaiementCommePaye(
            @PathVariable String id) {

        Paiement paiement = paiementService.marquerCommePaye(id);

        return ResponseEntity.ok(paiement);
    }
}


