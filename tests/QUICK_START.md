# Guide Rapide - Tests de Performance

## Prérequis

1. **JMeter installé**
   - Windows : Télécharger depuis https://jmeter.apache.org/download_jmeter.cgi
   - macOS : `brew install jmeter`
   - Linux : `sudo apt-get install jmeter` ou télécharger depuis le site

2. **Services lancés**
   ```bash
   # Terminal 1 - Service Voiture
   cd service-voiture
   mvn spring-boot:run
   
   # Terminal 2 - Service Client
   cd service-client
   mvn spring-boot:run
   ```

## Exécution rapide

### Option 1 : Via scripts (recommandé)

**Linux/macOS** :
```bash
chmod +x tests/run-tests.sh
./tests/run-tests.sh all
```

**Windows PowerShell** :
```powershell
.\tests\run-tests.ps1 all
```

### Option 2 : Via JMeter GUI

1. Ouvrir JMeter
2. Ouvrir un fichier `.jmx` depuis `tests/jmeter/`
3. Modifier les paramètres si nécessaire (Threads, Ramp-up, Duration)
4. Cliquer sur "Run" > "Start"
5. Observer les résultats dans les listeners

### Option 3 : Via ligne de commande JMeter

```bash
# Test RestTemplate avec 100 threads
jmeter -n -t tests/jmeter/test-rest-template.jmx \
  -JTHREADS=100 \
  -JRAMP_UP=10 \
  -JDURATION=60 \
  -l results/rest-100.jtl \
  -e -o results/rest-100-report

# Test Feign avec 100 threads
jmeter -n -t tests/jmeter/test-feign.jmx \
  -JTHREADS=100 \
  -l results/feign-100.jtl \
  -e -o results/feign-100-report

# Test WebClient avec 100 threads
jmeter -n -t tests/jmeter/test-webclient.jmx \
  -JTHREADS=100 \
  -l results/webclient-100.jtl \
  -e -o results/webclient-100-report
```

## Charges recommandées

Exécuter chaque test avec les charges suivantes :
- 10 threads
- 50 threads
- 100 threads
- 200 threads
- 500 threads (ou 300 si la machine est limitée)

## Analyse des résultats

### Via les rapports HTML

Les rapports HTML générés contiennent :
- Graphiques de performance
- Statistiques détaillées (moyenne, min, max, P95, P99)
- Débit (req/s)
- Taux d'erreur

Ouvrir : `results/[endpoint]_[threads]threads_[timestamp]_report/index.html`

### Métriques clés à noter

1. **Temps moyen de réponse** (ms)
2. **P95** - 95ème percentile (ms)
3. **Débit** - Requêtes par seconde (req/s)
4. **Taux d'erreur** - Pourcentage de requêtes échouées

Utilisez le template `tests/RESULTS_TEMPLATE.md` pour noter vos résultats.

## Exemple de résultats attendus

Avec 100 threads et un délai de 20ms côté service voiture :

| Client | Temps moyen (ms) | P95 (ms) | Débit (req/s) |
|--------|------------------|----------|---------------|
| RestTemplate | ~25-30 | ~40-50 | ~3000-4000 |
| Feign | ~25-30 | ~40-50 | ~3000-4000 |
| WebClient | ~25-30 | ~40-50 | ~3000-4000 |

*Note : Les valeurs réelles peuvent varier selon la machine et les conditions de test.*

## Tests avec Eureka/Consul

1. Activer Eureka/Consul dans `application.properties`
2. Lancer le serveur de découverte
3. Relancer les services
4. Réexécuter les tests JMeter

Les résultats peuvent varier légèrement selon le mode de découverte utilisé.

## Dépannage

### Erreur : "JMeter not found"
- Vérifier que JMeter est dans le PATH
- Ou définir `JMETER_HOME` dans les scripts

### Erreur : "Connection refused"
- Vérifier que les services sont lancés
- Vérifier les ports (8081 pour voiture, 8082 pour client)

### Tests trop lents
- Réduire le nombre de threads
- Réduire la durée du test
- Vérifier les ressources système (CPU, RAM)

