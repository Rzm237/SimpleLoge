package com.example.simplelogeback;

import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.utils.StatutPaiement;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class PaiementResponseDTO {

    private String id;
    private Date mois;
    private int montant;
    private StatutPaiement statut;

    private Logement logement;
    private Locataire locataire;
}
