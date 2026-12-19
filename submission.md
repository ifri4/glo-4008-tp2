# Description de la remise

### Nom complet: Mohammed Ilef Ikhelef, Daigle, Benoit, Ntamen, Mesmin
### NIP: 536 836 653, 
### Liste des codes et descriptions des fonctionnalités sélectionnées:
- (FA32) Intégration de Prometheus pour surveiller la consommation CPU et mémoire des pods Kubernetes (5 %)

- (FA34) Intégration de Grafana pour visualiser la consommation CPU et mémoire des pods à partir des métriques collectées par Prometheus (10 %)

### Directives nécessaires à la correction

#### FA32 – Prometheus

Exécuter la commande suivante pour accéder à Prometheus :

```bash
kubectl port-forward svc/prometheus 9090:9090
```

Accéder à http://localhost:9090/targets pour vérifier que les trois nœuds sont en état UP.

#### FA34 – Grafana

Exécuter la commande suivante pour accéder à Grafana :

```bash
kubectl port-forward svc/grafana 3000:3000
```

Accéder à http://localhost:3000 pour consulter le tableau de bord préconfiguré. Aucune authentification n'est nécessaire.

### Commentaires généraux:
XXXXX