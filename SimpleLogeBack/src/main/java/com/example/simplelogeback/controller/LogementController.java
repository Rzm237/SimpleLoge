package com.example.simplelogeback.controller;

import com.example.simplelogeback.entity.Locataire;
import com.example.simplelogeback.entity.Logement;
import com.example.simplelogeback.service.LocataireService;
import com.example.simplelogeback.service.LogementService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("api/logement")
public class LogementController {
    private LogementService logementService;

    public LogementController(LogementService logementService) {
        this.logementService = logementService;
    }

    @GetMapping(path = "{id}")
    public ResponseEntity<?> getLogement(@PathVariable String id) {
        return logementService.getLogementById(id);
    }

    @GetMapping
    public List<Logement> getLogement() {
        return logementService.getAllLogements();
    }

    @PostMapping
    public void addLogement(@RequestBody Logement logement) {
        logementService.addLogement(logement);
    }

    @PutMapping(path = "{id}")
    public void updateLogement(@RequestBody Logement logement, @PathVariable String id) {
        logementService.updateLogement(logement,id);
    }

    @DeleteMapping("{id}")
    public void deleteLogement(String id) {
        logementService.deleteLogement(id);
    }
}
