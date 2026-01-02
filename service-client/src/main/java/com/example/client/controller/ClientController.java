package com.example.client.controller;

import com.example.client.model.Voiture;
import com.example.client.service.VoitureService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/clients")
public class ClientController {

    @Autowired
    private VoitureService voitureService;

    /**
     * Endpoint utilisant RestTemplate (ou RestClient en Spring 6+)
     * GET /api/clients/{id}/car/rest
     */
    @GetMapping("/{id}/car/rest")
    public ResponseEntity<Voiture> getCarByClientRest(@PathVariable Long id) {
        Voiture voiture = voitureService.getVoitureByClientRest(id);
        return ResponseEntity.ok(voiture);
    }

    /**
     * Endpoint utilisant Feign
     * GET /api/clients/{id}/car/feign
     */
    @GetMapping("/{id}/car/feign")
    public ResponseEntity<Voiture> getCarByClientFeign(@PathVariable Long id) {
        Voiture voiture = voitureService.getVoitureByClientFeign(id);
        return ResponseEntity.ok(voiture);
    }

    /**
     * Endpoint utilisant WebClient
     * GET /api/clients/{id}/car/webclient
     */
    @GetMapping("/{id}/car/webclient")
    public ResponseEntity<Voiture> getCarByClientWebClient(@PathVariable Long id) {
        Voiture voiture = voitureService.getVoitureByClientWebClient(id);
        return ResponseEntity.ok(voiture);
    }
}

