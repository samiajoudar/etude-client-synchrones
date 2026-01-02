# Étude des Clients HTTP Synchrones - Spring Boot

Ce projet contient deux services Spring Boot pour comparer les performances de différents clients HTTP synchrones.

## Structure du projet

- **service-voiture** : Service qui expose une API pour récupérer les voitures d'un client
- **service-client** : Service qui appelle le service voiture avec trois méthodes différentes (REST, Feign, WebClient)

## Service Voiture

### Configuration
- Port : 8081
- Endpoint : `GET /api/cars/byClient/{clientId}`
- Délai artificiel : 20ms pour les tests de performance

### Lancer le service
```bash
cd service-voiture
mvn spring-boot:run
```

### Test
```bash
curl http://localhost:8081/api/cars/byClient/1
```

Réponse attendue :
```json
{
  "id": 10,
  "marque": "Toyota",
  "modele": "Yaris",
  "clientId": 1
}
```

## Service Client

### Configuration
- Port : 8082
- Endpoints :
  - `GET /api/clients/{id}/car/rest` - Utilise **RestTemplate** (synchrone classique)
  - `GET /api/clients/{id}/car/feign` - Utilise **Feign Client** (déclaratif)
  - `GET /api/clients/{id}/car/webclient` - Utilise **WebClient** (réactif utilisé en synchrone)

### Lancer le service
```bash
cd service-client
mvn spring-boot:run
```

### Tests
**Important** : Assurez-vous que le Service Voiture est lancé sur le port 8081 avant de tester.

```bash
# Test avec RestTemplate
curl http://localhost:8082/api/clients/1/car/rest

# Test avec Feign
curl http://localhost:8082/api/clients/1/car/feign

# Test avec WebClient
curl http://localhost:8082/api/clients/1/car/webclient
```

Tous les endpoints doivent retourner la même réponse :
```json
{
  "id": 10,
  "marque": "Toyota",
  "modele": "Yaris",
  "clientId": 1
}
```

## Implémentation des Clients HTTP

### B1 - RestTemplate
- **Bean configuré** : `RestTemplateConfig` avec `@LoadBalanced` pour le support du load balancing
- **Utilisation** : Client HTTP synchrone classique, simple mais considéré comme "ancien"
- **Avantage** : Simple et direct
- **Inconvénient** : Code verbeux, pas de support natif pour la réactivité

### B2 - Feign Client
- **Activation** : `@EnableFeignClients` sur la classe principale
- **Interface** : `VoitureFeignClient` avec annotation `@FeignClient`
- **Utilisation** : Approche déclarative, réduit fortement le code
- **Avantage** : Code très lisible, pas de build d'URL manuel, pas de logique HTTP bas niveau
- **Inconvénient** : Nécessite une interface par service

### B3 - WebClient
- **Bean configuré** : `WebClientConfig` avec `@LoadBalanced` pour le support du load balancing
- **Utilisation** : Client réactif utilisé en mode synchrone via `block()` pour ce lab
- **Avantage** : Client moderne, support de la réactivité, non-bloquant en production
- **Inconvénient** : Utilisé en synchrone dans ce lab (via `block()`) pour comparaison équitable

## Dépendances

### Service Voiture
- Spring Web
- Spring Boot Actuator
- Eureka Client (désactivé par défaut pour les tests)

### Service Client
- Spring Web
- Spring Boot Actuator
- Spring WebFlux (pour WebClient)
- Eureka Client (désactivé par défaut pour les tests)
- OpenFeign
- Spring Cloud LoadBalancer (pour @LoadBalanced)

## Tests de Performance

Des tests JMeter sont disponibles pour comparer les performances des trois clients HTTP.

### Fichiers de test

Les fichiers JMeter se trouvent dans `tests/jmeter/` :
- `test-rest-template.jmx` - Test pour RestTemplate
- `test-feign.jmx` - Test pour Feign
- `test-webclient.jmx` - Test pour WebClient

### Charges testées

- 10 utilisateurs simultanés
- 50 utilisateurs simultanés
- 100 utilisateurs simultanés
- 200 utilisateurs simultanés
- 500 utilisateurs simultanés (ou 300 si la machine est limitée)

### Exécution rapide

**Via scripts** :
```bash
# Linux/macOS
chmod +x tests/run-tests.sh
./tests/run-tests.sh all

# Windows PowerShell
.\tests\run-tests.ps1 all
```

**Via JMeter directement** :
```bash
# Test RestTemplate avec 100 threads
jmeter -n -t tests/jmeter/test-rest-template.jmx -JTHREADS=100 -l results/rest-100.jtl -e -o results/rest-100-report
```

Voir `tests/jmeter/README.md` pour plus de détails.

### Métriques à noter

Pour chaque test, noter :
- **Temps moyen de réponse** (ms)
- **P95** - 95ème percentile (ms)
- **Débit** - Requêtes par seconde (req/s)
- **Taux d'erreur** - Pourcentage de requêtes échouées

Utilisez le template `tests/RESULTS_TEMPLATE.md` pour noter vos résultats.

## Notes

- Les services sont configurés pour fonctionner en mode URL fixe (sans Eureka) pour faciliter les tests initiaux
- Pour utiliser Eureka/Consul avec les noms logiques :
  - Activer Eureka dans `application.properties` (définir `eureka.client.enabled=true`)
  - Utiliser le nom logique `service-voiture` au lieu de l'URL fixe
- Le service voiture simule un délai de traitement de 20ms pour rendre les différences de performance plus visibles
- Les données sont stockées en mémoire (pas de base de données)
- Les trois clients sont configurés avec `@LoadBalanced` pour supporter le load balancing quand Eureka est activé

