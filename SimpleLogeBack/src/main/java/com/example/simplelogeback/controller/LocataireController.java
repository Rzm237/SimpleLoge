package com.example.simplelogeback.controller;

import com.example.simplelogeback.LocataireRequestDTO;
import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.service.LocataireService;
import lombok.Data;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("api/locataire")
public class LocataireController {

    private LocataireService locataireService;

    public LocataireController(LocataireService locataireService) {
        this.locataireService = locataireService;
    }

    @GetMapping(path = "{id}")
    public ResponseEntity<?> getLocataire(@PathVariable String id) {
        return locataireService.getLocataireById(id);
    }

    @GetMapping
    public List<Locataire> getLocataires() {
        return locataireService.getAllLocataire();
    }

//    @PostMapping("{id}")
//    public void addLocataire(@RequestBody Locataire locataire,@PathVariable String id) {
//        locataireService.addLocataire(locataire,id);
//    }

    @PostMapping
    public ResponseEntity<Locataire> creerLocataire(
            @RequestBody LocataireRequestDTO dto) {

        Locataire locataire =
                locataireService.creerLocataireAvecPaiement(dto);

        return ResponseEntity.status(HttpStatus.CREATED).body(locataire);
    }

    @PutMapping(path = "{id}")
    public void updateLocataire(@RequestBody Locataire locataire, @PathVariable String id) {
        locataireService.updateLocataire(locataire,id);
    }

    @DeleteMapping("{id}")
    public void delete(String id) {
        locataireService.deleteLocataire(id);
    }
}

@Data
class RequestLocataire {
    private String nom;
    private String telephone;
}