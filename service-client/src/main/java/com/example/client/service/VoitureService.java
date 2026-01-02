package com.example.client.service;

import com.example.client.model.Voiture;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.reactive.function.client.WebClient;
import reactor.core.publisher.Mono;

@Service
public class VoitureService {

    @Value("${service.voiture.url:http://localhost:8081}")
    private String voitureServiceUrl;

    @Autowired
    private VoitureFeignClient voitureFeignClient;

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private WebClient.Builder webClientBuilder;

    /**
     * Appel au service voiture avec RestTemplate (synchrone classique)
     * 
     * En mode URL fixe (test) : utilise service.voiture.url
     * En mode Eureka/Consul : peut utiliser le nom logique "service-voiture"
     * grâce au @LoadBalanced sur le bean RestTemplate
     */
    public Voiture getVoitureByClientRest(Long clientId) {
        // Mode URL fixe pour les tests initiaux
        String url = voitureServiceUrl + "/api/cars/byClient/" + clientId;
        
        // Alternative avec nom logique (si Eureka est activé) :
        // String url = "http://service-voiture/api/cars/byClient/" + clientId;
        
        return restTemplate.getForObject(url, Voiture.class);
    }

    /**
     * Appel au service voiture avec Feign (déclaratif)
     * 
     * Feign réduit fortement le code : pas de build d'URL manuel,
     * pas de logique HTTP bas niveau. Très apprécié pour la lisibilité.
     */
    public Voiture getVoitureByClientFeign(Long clientId) {
        return voitureFeignClient.getVoitureByClient(clientId);
    }

    /**
     * Appel au service voiture avec WebClient (utilisé en synchrone dans ce lab)
     * 
     * WebClient est un client réactif. Le lab l'utilise en "synchrone"
     * via block() pour comparer à armes égales avec RestTemplate et Feign.
     * En production, il est souvent utilisé en non-bloquant.
     */
    public Voiture getVoitureByClientWebClient(Long clientId) {
        // Mode URL fixe pour les tests initiaux
        String url = voitureServiceUrl + "/api/cars/byClient/" + clientId;
        
        // Alternative avec nom logique (si Eureka est activé) :
        // String url = "http://service-voiture/api/cars/byClient/" + clientId;
        
        WebClient webClient = webClientBuilder.build();
        Mono<Voiture> mono = webClient.get()
                .uri(url)
                .retrieve()
                .bodyToMono(Voiture.class);
        
        // Blocage pour obtenir le résultat (mode sync du TP)
        return mono.block();
    }
}

