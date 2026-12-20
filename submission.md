# Description de la remise

### Nom complet: Mohammed Ilef Ikhelef, Daigle Benoit, Ntamen Mesmin
### NIP: 536 836 653, 537 002 267, 537 327 212
### Liste des codes et descriptions des fonctionnalités sélectionnées:
- (FA32) Intégration de Prometheus pour surveiller la consommation CPU et mémoire des pods Kubernetes (5 %)

- (FA34) Intégration de Grafana pour visualiser la consommation CPU et mémoire des pods à partir des métriques collectées par Prometheus (10 %)

- (FA31) Intégration de Loki et Grafana Alloy pour la collecte et la centralisation des journaux des microservices Kubernetes (5 %)

- (FA1) Sécurisation des communications externes en HTTPS avec Caddy et des certificats TLS générés automatiquement par une autorité de certification locale (10 %)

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


#### FA1 – HTTPS

Exécuter la commande suivante :

```bash
kubectl port-forward svc/sentence-https 8443:443
```

Accéder à https://localhost:8443. Un avertissement du navigateur est attendu en raison de l'utilisation d'une autorité de certification locale.

Pour vérifier automatiquement le certificat et les routes HTTPS :

```bash
bash submission/fa1/test-https.sh
```

### Commentaires généraux:
Pour FA1 on a implémentée en utilisant Caddy, qui agit comme reverse proxy et génère automatiquement les certificats TLS à partir d'une autorité de certification locale. Cela permet de sécuriser les échanges entre le client et l’application tout en gardant les ingress existants.