package com.example.simplelogeback.repository;

import com.example.simplelogeback.entity.Utilisateur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UtilisateurRepository extends JpaRepository<Utilisateur, String> {
    boolean findUtilisateurByEmailAndPassword(String email, String password);
}
