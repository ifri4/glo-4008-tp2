# Description de la remise

### Nom complet: Mohammed Ilef Ikhelef
### NIP: 536 836 653
### Liste des codes et descriptions des fonctionnalités sélectionnées:
- (FA32) Intégration de Prometheus pour surveiller la consommation CPU et mémoire des pods Kubernetes (5 %)

- (FA34) Intégration de Grafana pour visualiser la consommation CPU et mémoire des pods à partir des métriques collectées par Prometheus (10 %)

- (FA31) Intégration de Loki et Grafana Alloy pour la collecte et la centralisation des journaux des microservices Kubernetes (5 %)

### Directives nécessaires à la correction

#### FA32 – Prometheus

Exécuter la commande suivante pour accéder à Prometheus :

```bash
kubectl port-forward svc/prometheus 9090:9090
```

Les noeuds se trouve à l'adresse : http://localhost:9090/targets

#### FA34 – Grafana

Exécuter la commande suivante pour accéder à Grafana :

```bash
kubectl port-forward svc/grafana 3000:3000
```

tableau de bord à l'adresse :  http://localhost:3000

#### FA31 – Gestion des journaux

Les journaux des microservices sont accessibles dans le panneau
`Journaux des microservices` du tableau de bord Grafana.
Voir les directives de la fonctionnalité FA34 (Grafana) pour y accéder!

### Commentaires généraux:
XXXXX