package com.example.simplelogeback.entity;

import com.example.simplelogeback.utils.Statut;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
public class Locataire {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    private String nom;
    private String telephone;
    @OneToOne(cascade = CascadeType.ALL)
    private Logement logement;

}
