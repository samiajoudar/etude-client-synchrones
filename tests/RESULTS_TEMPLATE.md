# Template de Résultats des Tests de Performance

Utilisez ce template pour noter les résultats de vos tests JMeter.

## Configuration du test

- **Date** : 
- **Machine** : 
- **JMeter Version** : 
- **Mode** : [ ] URL fixe  [ ] Eureka  [ ] Consul

---

## RestTemplate - /api/clients/1/car/rest

| Threads | Temps moyen (ms) | P95 (ms) | P99 (ms) | Débit (req/s) | Taux d'erreur (%) | Notes |
|---------|------------------|----------|----------|--------------|-------------------|-------|
| 10      |                  |          |          |              |                   |       |
| 50      |                  |          |          |              |                   |       |
| 100     |                  |          |          |              |                   |       |
| 200     |                  |          |          |              |                   |       |
| 500     |                  |          |          |              |                   |       |

---

## Feign - /api/clients/1/car/feign

| Threads | Temps moyen (ms) | P95 (ms) | P99 (ms) | Débit (req/s) | Taux d'erreur (%) | Notes |
|---------|------------------|----------|----------|--------------|-------------------|-------|
| 10      |                  |          |          |              |                   |       |
| 50      |                  |          |          |              |                   |       |
| 100     |                  |          |          |              |                   |       |
| 200     |                  |          |          |              |                   |       |
| 500     |                  |          |          |              |                   |       |

---

## WebClient - /api/clients/1/car/webclient

| Threads | Temps moyen (ms) | P95 (ms) | P99 (ms) | Débit (req/s) | Taux d'erreur (%) | Notes |
|---------|------------------|----------|----------|--------------|-------------------|-------|
| 10      |                  |          |          |              |                   |       |
| 50      |                  |          |          |              |                   |       |
| 100     |                  |          |          |              |                   |       |
| 200     |                  |          |          |              |                   |       |
| 500     |                  |          |          |              |                   |       |

---

## Comparaison globale

### Temps moyen de réponse (ms)

| Threads | RestTemplate | Feign | WebClient | Meilleur |
|---------|--------------|-------|-----------|----------|
| 10      |              |       |           |          |
| 50      |              |       |           |          |
| 100     |              |       |           |          |
| 200     |              |       |           |          |
| 500     |              |       |           |          |

### P95 (ms)

| Threads | RestTemplate | Feign | WebClient | Meilleur |
|---------|--------------|-------|-----------|----------|
| 10      |              |       |           |          |
| 50      |              |       |           |          |
| 100     |              |       |           |          |
| 200     |              |       |           |          |
| 500     |              |       |           |          |

### Débit (req/s)

| Threads | RestTemplate | Feign | WebClient | Meilleur |
|---------|--------------|-------|-----------|----------|
| 10      |              |       |           |          |
| 50      |              |       |           |          |
| 100     |              |       |           |          |
| 200     |              |       |           |          |
| 500     |              |       |           |          |

---

## Observations et conclusions

### Points clés observés :

1. 
2. 
3. 

### Recommandations :

1. 
2. 
3. 

---

## Notes supplémentaires

- 
- 
- 

