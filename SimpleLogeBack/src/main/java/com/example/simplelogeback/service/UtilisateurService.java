package com.example.simplelogeback.service;

import com.example.simplelogeback.entity.Utilisateur;
import com.example.simplelogeback.repository.UtilisateurRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UtilisateurService {

    private final UtilisateurRepository utilisateurRepository;

    public UtilisateurService(UtilisateurRepository utilisateurRepository) {
        this.utilisateurRepository = utilisateurRepository;
    }

    public ResponseEntity<?> getUtilisateurById(String id) {
        Optional<Utilisateur> optionalUtilisateur = utilisateurRepository.findById(id);
        if (optionalUtilisateur.isPresent()) {
            return ResponseEntity.ok(optionalUtilisateur.get());
        }else{
            return ResponseEntity.notFound().build();
        }
    }

    public List<Utilisateur> getAllUtilisateurs() {
        return utilisateurRepository.findAll();
    }

    public void addUtilisateur(Utilisateur utilisateur) {
        utilisateurRepository.save(utilisateur);
    }

    public void deleteUtilisateur(String id) {
        utilisateurRepository.deleteById(id);
    }

    public void updateUtilisateur(Utilisateur utilisateur, String id) {
        Optional<Utilisateur> optionalUtilisateur= utilisateurRepository.findById(id);
        if (optionalUtilisateur.isPresent()) {
            Utilisateur utilisateur1 = optionalUtilisateur.get();
            utilisateur1.setEmail(utilisateur.getEmail());
            utilisateur1.setPassword(utilisateur.getPassword());
            utilisateurRepository.save(utilisateur1);
        }else{
            throw new RuntimeException("Utilisateur non trouvé");
        }
    }

    public boolean login(String email, String password) {
        return utilisateurRepository.findUtilisateurByEmailAndPassword(email,password);
    }
}
