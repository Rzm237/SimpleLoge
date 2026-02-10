package com.example.simplelogeback.entity;

import com.example.simplelogeback.utils.StatutPaiement;
import jakarta.persistence.*;
import lombok.Data;

import java.util.Date;

@Entity
@Data
public class Paiement {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    private Date mois;
    private int montant;
    private StatutPaiement statut;
    @OneToOne(cascade = CascadeType.ALL)
    private Logement logement;
}
