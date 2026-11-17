# 🏔️ Mountain Journey - Copilot Instructions

## 📋 Overview

**Mountain Journey** est une application web pour créer, gérer et partager des sentiers de randonnée avec un moteur 3D puissant.

L'application utilise une architecture **microservices** avec trois modules principaux :
- **Frontend (mj-front)** : Interface utilisateur
- **Auth Service (mj-auth)** : Gestion de l'authentification et des utilisateurs
- **Engine (mj-moteur)** : Moteur 3D et logique métier pour les sentiers

---

## 🏗️ Architecture Générale

```
mountain-journey/
├── mj-front/          # Frontend Angular
├── mj-auth/           # Service d'authentification (Spring Boot)
├── mj-moteur/         # Moteur 3D (Spring Boot)
├── libs/              # Librairies partagées
├── Documentation/     # Docs du projet
└── docker-compose.yml # Orchestration
```

---

## 📦 Module 1 : Frontend (mj-front)

**Technologie** : Angular + TypeScript
**Port** : 4200 (développement)

### Rôle
- Interface utilisateur web pour les utilisateurs
- Gestion des sentiers (création, édition, visualisation)
- Visualisation 3D des cartes avec Mapbox
- Authentification utilisateur
- Gestion du profil et des préférences

### Points clés
- Utilise **Mapbox API** pour l'affichage des cartes
- Consomme l'API du **mj-auth** pour l'authentification
- Communique avec **mj-moteur** pour les données de sentiers
- Structure: `src/` contient l'application Angular
- Configuration proxy: `proxy.conf.json` pour les appels API

### Commands
```bash
npm run front:install  # Installation des dépendances
npm run front:start    # Démarrage du serveur dev
npm run front:build    # Build de production
npm run front:test     # Tests
```

---

## 🔐 Module 2 : Auth Service (mj-auth)

**Technologie** : Spring Boot (Java/Maven)
**Port** : 8081 (par défaut)

### Rôle
- Gestion de l'authentification des utilisateurs
- Gestion des comptes utilisateurs
- Génération et validation des tokens (JWT)
- Contrôle d'accès et permissions
- Stockage des données utilisateur

### Points clés
- API REST pour l'authentification
- Sécurisation avec JWT ou Spring Security
- Base de données pour les utilisateurs
- Endpoints principaux pour login/register/logout
- Intégration avec le frontend via CORS

### Commands
```bash
npm run auth:install   # Maven install
npm run auth:start     # Démarrage du service
npm run auth:test      # Tests unitaires
```

---

## 🚂 Module 3 : Engine / Moteur (mj-moteur)

**Technologie** : Spring Boot (Java/Maven)
**Port** : 8080 (par défaut)

### Rôle
- Moteur 3D pour la visualisation des sentiers
- Gestion des données géographiques
- Génération et traitement des cartes
- Calcul des itinéraires
- Stockage et récupération des sentiers

### Points clés
- API REST pour accéder aux sentiers
- Traitement des données géospatiales (latitude, longitude, altitude)
- Connexion à Mapbox pour l'affichage 3D
- Peut utiliser une base de données spatiale (PostGIS, etc.)
- Logique métier pour les sentiers

### Commands
```bash
npm run moteur:install # Maven install
npm run moteur:start   # Démarrage du service
npm run moteur:test    # Tests unitaires
```

---

## 🚀 Démarrage de l'Application

### Installation Complète
```bash
npm run install  # Installe tous les modules
```

### Démarrage Local (Développement)
```bash
npm run start  # Lance tous les services en concurrent
```

### Docker
```bash
npm run docker:build  # Build les images Docker
npm run docker:up     # Lance les conteneurs
npm run docker:down   # Arrête et supprime les conteneurs
npm run docker:logs   # Affiche les logs
```

---

## 📡 Communication Entre Modules

### Frontend ↔ Auth Service
- **Purpose** : Authentification et gestion des sessions
- **Protocol** : REST API + CORS
- **Endpoints clés** : `/api/auth/login`, `/api/auth/register`, `/api/auth/logout`

### Frontend ↔ Engine
- **Purpose** : Récupération et affichage des sentiers
- **Protocol** : REST API + CORS
- **Endpoints clés** : `/api/trails`, `/api/trails/{id}`, `/api/map/3d`

### Auth Service ↔ Engine
- **Purpose** : Validation des tokens, permissions
- **Protocol** : HTTP/REST
- **Tokens** : Vérifient les JWT du service auth

---

## 🗂️ Structure des Fichiers Importants

### Frontend
- `src/app/` : Composants Angular principaux
- `src/app/services/` : Services pour les appels API
- `src/app/components/` : Composants UI
- `src/environments/` : Configuration par environnement
- `proxy.conf.json` : Configuration proxy pour les APIs

### Auth Service
- `src/main/java/` : Code Java/Spring Boot
- `pom.xml` : Dépendances Maven
- `src/main/resources/application.properties` : Configuration

### Engine
- `src/main/java/` : Code Java/Spring Boot
- `pom.xml` : Dépendances Maven
- `src/main/resources/application.properties` : Configuration

---

## ⚙️ Configuration Recommandée pour Copilot

Quand vous travaillez sur un module spécifique :

1. **Mode Frontend** : Focus sur Angular, TypeScript, composants UI
2. **Mode Auth** : Focus sur Spring Boot, sécurité, JWT, authentification
3. **Mode Engine** : Focus sur données géospatiales, APIs REST, logique métier

---

## 🔧 Troubleshooting Rapide

| Problème | Solution |
|----------|----------|
| Port déjà utilisé | Changer le port dans `application.properties` |
| CORS errors | Vérifier la configuration CORS dans les services |
| Build Maven échoue | Exécuter `mvn clean install -U` |
| Frontend ne se connecte pas à l'API | Vérifier `proxy.conf.json` et les CORS headers |
| Docker ne démarre pas | Vérifier `docker-compose.yml` et les fichiers Dockerfile |

---

## 📚 Documentation Additionnelle

- Voir `README.MD` pour les détails généraux
- Voir `TODO.MD` pour les tâches en cours
- Dossier `Documentation/` pour la documentation projet

---

## 👤 Auteur

Figueira Thibaut

Projet libre d'utilisation si vous intégrez le nom de l'auteur.
