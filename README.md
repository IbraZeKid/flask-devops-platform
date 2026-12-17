# Flask DevOps Platform

![CI/CD Pipeline](https://github.com/IbraZeKid/flask-devops-platform/actions/workflows/ci-cd.yml/badge.svg)
![Docker Image](https://img.shields.io/docker/v/ibrazekid/flask-devops-app?label=Docker%20Hub&color=0db7ed)
![Python](https://img.shields.io/badge/Python-3.11-blue)
![License](https://img.shields.io/badge/license-MIT-green)

Plateforme DevOps de bout en bout autour d'une application Python Flask : intégration et livraison continues avec GitHub Actions, scan de vulnérabilités, conteneurisation Docker, Infrastructure as Code (Terraform, Ansible) et observabilité (Prometheus, Grafana).

---

## Architecture

### Pipeline CI/CD

```mermaid
flowchart LR
    dev([Push ou pull request]) --> test
    dev --> tf

    subgraph ci["GitHub Actions"]
        test["Tests et lint<br/>pytest + flake8"]
        tf["Terraform<br/>fmt + validate"]
        scan["Scan de vulnérabilités<br/>Trivy"]
        push["Build et push<br/>image multi-stage"]
        test --> scan
        test --> push
        scan --> push
    end

    push -->|branche main uniquement| hub[(Docker Hub)]
```

### Stack applicative (Docker Compose)

```mermaid
flowchart LR
    user([Utilisateur]) -->|port 80| nginx["Nginx<br/>reverse proxy"]
    nginx --> app["Flask<br/>port 5000"]
    app --> db[("PostgreSQL")]
    prom["Prometheus"] -->|scrape /metrics| app
    grafana["Grafana<br/>port 3000"] --> prom
```

---

## Stack technique

| Couche | Technologie | Pourquoi ce choix |
|--------|-------------|-------------------|
| CI/CD | GitHub Actions | Intégré à GitHub, gratuit, YAML déclaratif |
| Qualité | pytest + flake8 | Tests unitaires + lint avant tout merge |
| Sécurité | Trivy (Aqua Security) | Scan CVE sur l'image Docker à chaque build |
| Build | Docker multi-stage | Image prod ~120MB au lieu de ~800MB |
| Registry | Docker Hub | Standard industrie, intégration CI native |
| IaC | Terraform + Ansible | Infrastructure et configuration as code |
| Monitoring | Prometheus + Grafana | Stack observabilité production standard |

---

## Lancer en local

```bash
# Prérequis : Docker Desktop installé

git clone https://github.com/IbraZeKid/flask-devops-platform.git
cd flask-devops-platform

docker compose up --build

# Accès :
# App        → http://localhost
# Grafana    → http://localhost:3000  (admin/admin)
# Prometheus → http://localhost:9090
```

---

## Commandes

```bash
make help      # Voir toutes les commandes disponibles
make test      # Lancer les tests pytest localement
make build     # Construire l'image Docker
make scan      # Scanner les vulnérabilités avec Trivy
make clean     # Nettoyer l'environnement local
```

---

## Pipeline CI/CD — Fonctionnement

Chaque push sur `main` ou `develop`, et chaque pull request vers `main`, déclenche :

1. **Tests et lint** : pytest et flake8. Si un test échoue, le pipeline s'arrête.
2. **Terraform** : `fmt -check` et `validate`, en parallèle des tests.
3. **Scan de vulnérabilités** : Trivy analyse l'image Docker (sévérités MEDIUM à CRITICAL, rapport non bloquant pour l'instant).
4. **Build et push** : sur `main` uniquement, l'image est taguée avec le SHA du commit et poussée sur Docker Hub.

Le déploiement automatique sur un serveur est prévu dans une prochaine phase.
---

## État du projet

### ✅ Phase 1 — Pipeline CI/CD (terminée)
- [x] Application Flask avec endpoints `/`, `/health`, `/metrics`
- [x] Tests unitaires pytest (3 tests)
- [x] Dockerfile multi-stage (image prod légère)
- [x] Docker Compose complet (Flask + Nginx + PostgreSQL + Prometheus + Grafana)
- [x] Pipeline GitHub Actions (tests + scan Trivy + build + push Docker Hub)
- [x] Terraform : déploiement local avec le provider Docker (validation des variables, `lifecycle`)
- [x] Contrôle du code Terraform dans la CI (`fmt` + `validate`)
- [ ] Ansible : playbook de configuration d'un serveur (rédigé, en attente d'une cible)
- [x] Makefile pour unifier les commandes

### 🔄 Phase 2 — Kubernetes (à venir)
- [ ] Manifestes Kubernetes (Deployment, Service, Ingress)
- [ ] Horizontal Pod Autoscaler (HPA)
- [ ] ConfigMap et Secrets K8s
- [ ] Déploiement sur cluster (kind local ou EKS Free Tier)
- [ ] Pipeline GitOps avec ArgoCD

### Phase 3 : cloud AWS avec Terraform (à venir)
- [ ] VPC avec sous-réseaux publics et privés
- [ ] EC2 et Auto Scaling Group
- [ ] RDS PostgreSQL managé
- [ ] Application Load Balancer
- [ ] State Terraform distant sur S3 avec verrouillage natif (`use_lockfile`)
- [ ] Environnements dev et prod isolés (un state et des droits par environnement)

---

## Structure du projet

```text
flask-devops-platform/
├── .github/
│   └── workflows/
│       └── ci-cd.yml            # Pipeline GitHub Actions
├── app/
│   ├── main.py                  # Application Flask
│   ├── requirements.txt
│   └── tests/
│       └── test_main.py         # Tests pytest
├── docker/
│   ├── Dockerfile               # Build multi-stage
│   └── nginx.conf               # Reverse proxy
├── infra/
│   ├── terraform/
│   │   └── local/               # Déploiement local (provider Docker)
│   │       ├── main.tf
│   │       ├── variables.tf     # Variables avec validation
│   │       ├── outputs.tf
│   │       └── .terraform.lock.hcl
│   └── ansible/
│       ├── playbook.yml         # Configuration d'un serveur
│       └── inventory.ini
├── monitoring/
│   └── prometheus.yml           # Collecte des métriques
├── docker-compose.yml           # Stack de développement
├── docker-compose.prod.yml      # Stack de production
├── Makefile                     # Commandes unifiées
├── .gitattributes               # Fins de ligne LF
└── .gitignore
```

## Auteur

**Ibrahim Amadou DICKO**
Alternant DevOps/Cloud dans une fintech · Master Expert Réseaux, Infrastructure et Sécurité (IMIE Paris)
Disponible en CDI à partir de septembre 2027

[![LinkedIn](https://img.shields.io/badge/LinkedIn-ia--dicko-0077B5?logo=linkedin)](https://www.linkedin.com/in/ia-dicko/)
[![Email](https://img.shields.io/badge/Email-ibrahimdicko006%40gmail.com-D14836?logo=gmail)](mailto:ibrahimdicko006@gmail.com)