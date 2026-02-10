package com.example.simplelogeback.entity;

import com.example.simplelogeback.utils.StatutPaiement;
import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
public class Utilisateur {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    private String email;
    private String password;
}
