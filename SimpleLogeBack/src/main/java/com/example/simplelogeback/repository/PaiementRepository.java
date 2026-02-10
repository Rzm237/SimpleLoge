package com.example.simplelogeback.repository;

import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.entity.Paiement;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface PaiementRepository extends JpaRepository<Paiement, String> {
}
