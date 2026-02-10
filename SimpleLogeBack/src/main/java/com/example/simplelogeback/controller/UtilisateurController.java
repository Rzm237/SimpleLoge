package com.example.simplelogeback.controller;

import com.example.simplelogeback.entity.Utilisateur;
import com.example.simplelogeback.service.UtilisateurService;
import lombok.Data;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("api/utilisateur")
public class UtilisateurController {
    private UtilisateurService utilisateurService;

    public UtilisateurController(UtilisateurService utilisateurService) {
        this.utilisateurService = utilisateurService;
    }

    @GetMapping(path = "{id}")
    public ResponseEntity<?> getUtilisateur(@PathVariable String id) {
        return utilisateurService.getUtilisateurById(id);
    }

    @GetMapping("/allUsers")
    public List<Utilisateur> getUtilisateur() {
        return utilisateurService.getAllUtilisateurs();
    }

    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@RequestBody RequestUser request) {

        // Identifiants prédéfinis
        String predefinedEmail = "admin@loge.com";
        String predefinedPassword = "123456";

        if (
                predefinedEmail.equals(request.getEmail()) &&
                        predefinedPassword.equals(request.getPassword())
        ) {
            return ResponseEntity.ok(
                    new LoginResponse(true, "Connexion réussie")
            );
        } else {
            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(new LoginResponse(false, "Identifiants incorrects"));
        }
    }

    @PostMapping
    public void addUtilisateur(Utilisateur utilisateur) {
        utilisateurService.addUtilisateur(utilisateur);
    }

    @PutMapping(path = "{id}")
    public void updateUtilisateur(@RequestBody Utilisateur utilisateur, @PathVariable String id) {
        utilisateurService.updateUtilisateur(utilisateur,id);
    }

    @DeleteMapping("{id}")
    public void deleteUtilisateur(String id) {
        utilisateurService.deleteUtilisateur(id);
    }
}

@Data
class RequestUser{
    private String email;
    private String password;
}

@Data
class LoginResponse {
    private boolean success;
    private String message;

    public LoginResponse(boolean success, String message) {
        this.success = success;
        this.message = message;
    }

    // getters
}
