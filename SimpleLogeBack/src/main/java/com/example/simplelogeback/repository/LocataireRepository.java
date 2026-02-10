package com.example.simplelogeback.repository;

import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface LocataireRepository extends JpaRepository<Locataire, String> {
    Optional<Locataire> findByLogement(Logement logement);
}
