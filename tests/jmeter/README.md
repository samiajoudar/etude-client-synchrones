# Tests de Performance JMeter

Ce dossier contient les fichiers de test JMeter pour comparer les performances des trois clients HTTP synchrones.

## Prérequis

1. **JMeter** installé (version 5.5 ou supérieure)
   - Téléchargement : https://jmeter.apache.org/download_jmeter.cgi
   - Ou via Homebrew : `brew install jmeter` (macOS)
   - Ou via Chocolatey : `choco install jmeter` (Windows)

2. **Services lancés** :
   - Service Voiture sur le port 8081
   - Service Client sur le port 8082

## Structure des tests

Chaque fichier `.jmx` contient un test configuré avec :
- **Thread Group** : Nombre d'utilisateurs simultanés
- **HTTP Request** : Endpoint à tester
- **Listeners** : Résultats et statistiques

## Fichiers de test

### Tests individuels par endpoint
- `test-rest-template.jmx` - Test pour `/api/clients/1/car/rest`
- `test-feign.jmx` - Test pour `/api/clients/1/car/feign`
- `test-webclient.jmx` - Test pour `/api/clients/1/car/webclient`

### Test complet (tous les endpoints)
- `test-all-clients.jmx` - Test comparatif des 3 endpoints

## Charges recommandées

Les tests sont configurés avec les charges suivantes :
- **10 utilisateurs** simultanés
- **50 utilisateurs** simultanés
- **100 utilisateurs** simultanés
- **200 utilisateurs** simultanés
- **500 utilisateurs** simultanés (ou 300 si la machine est limitée)

## Exécution des tests

### Via l'interface graphique JMeter

1. Ouvrir JMeter
2. Ouvrir un fichier `.jmx`
3. Cliquer sur "Run" > "Start"
4. Observer les résultats en temps réel
5. Arrêter le test (Ctrl+E)
6. Exporter les résultats

### Via la ligne de commande (non-GUI, recommandé pour les tests de charge)

```bash
# Test RestTemplate
jmeter -n -t tests/jmeter/test-rest-template.jmx -l results/rest-template-results.jtl -e -o results/rest-template-report

# Test Feign
jmeter -n -t tests/jmeter/test-feign.jmx -l results/feign-results.jtl -e -o results/feign-report

# Test WebClient
jmeter -n -t tests/jmeter/test-webclient.jmx -l results/webclient-results.jtl -e -o results/webclient-report
```

**Paramètres** :
- `-n` : Mode non-GUI
- `-t` : Fichier de test
- `-l` : Fichier de résultats (JTL)
- `-e` : Générer un rapport HTML
- `-o` : Dossier de sortie du rapport

## Métriques à noter

Pour chaque test, noter :

1. **Temps moyen de réponse** (ms)
2. **P95** - 95ème percentile (ms)
3. **P99** - 99ème percentile (ms) (optionnel)
4. **Débit** - Requêtes par seconde (req/s)
5. **Taux d'erreur** - Pourcentage de requêtes échouées
6. **Temps min/max** - Temps de réponse min et max

## Analyse des résultats

Les rapports HTML générés contiennent :
- Graphiques de performance
- Statistiques détaillées
- Tableau récapitulatif

### Comparaison des résultats

Créer un tableau comparatif :

| Métrique | RestTemplate | Feign | WebClient |
|----------|--------------|-------|-----------|
| Temps moyen (ms) | | | |
| P95 (ms) | | | |
| Débit (req/s) | | | |
| Taux d'erreur (%) | | | |

## Notes importantes

- **En local** : 500 threads peuvent saturer la machine. Réduire à 300 si nécessaire.
- **Ramp-up** : Les tests utilisent un ramp-up de 10 secondes pour éviter un démarrage brutal
- **Durée** : Chaque test dure 60 secondes par défaut
- **Répétabilité** : Exécuter chaque test plusieurs fois pour obtenir des résultats cohérents

## Tests avec Eureka/Consul

Pour tester avec Eureka ou Consul :

1. Activer Eureka/Consul dans `application.properties`
2. Lancer le serveur de découverte
3. Relancer les services
4. Réexécuter les tests JMeter

Les résultats peuvent varier légèrement selon le mode de découverte utilisé.

