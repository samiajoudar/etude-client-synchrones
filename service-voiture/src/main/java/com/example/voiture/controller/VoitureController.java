package com.example.voiture.controller;

import com.example.voiture.model.Voiture;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/cars")
public class VoitureController {

    /**
     * Récupère la voiture d'un client
     * Simule un délai de traitement pour les tests de performance
     */
    @GetMapping("/byClient/{clientId}")
    public Voiture getVoitureByClient(@PathVariable Long clientId) {
        // Délai artificiel pour rendre les différences de performance plus visibles
        // 20ms pour ce lab
        try {
            Thread.sleep(20);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        // Simulation de données en mémoire (pas de base de données pour ce lab)
        // Pour clientId = 1, retourne une Toyota Yaris
        if (clientId == 1) {
            return new Voiture(10L, "Toyota", "Yaris", 1L);
        }
        
        // Pour les autres clients, retourne des données par défaut
        return new Voiture(
            clientId * 10L,
            "Marque-" + clientId,
            "Modele-" + clientId,
            clientId
        );
    }
}

