# 🏔️ Mountain Journey - Guide de Navigation Copilot

Bienvenue ! Ce guide vous aide à naviguer dans le projet Mountain Journey.

## 🗺️ Structure de la Documentation

```
.copilot/
├── instructions.md    ← Vue d'ensemble complète du projet
├── frontend.md        ← Guide du Frontend (mj-front)
├── auth.md            ← Guide du Service d'Auth (mj-auth)
├── engine.md          ← Guide du Moteur (mj-moteur)
└── NAVIGATION.md      ← Ce fichier
```

## 📚 Où Chercher

| Je veux... | Lire... | Module |
|-----------|---------|--------|
| Comprendre l'archi globale | `instructions.md` | - |
| Travailler sur l'interface | `frontend.md` | mj-front |
| Modifier l'authentification | `auth.md` | mj-auth |
| Ajouter des sentiers | `engine.md` | mj-moteur |
| Naviguer rapidement | Ce fichier | - |

## 🚀 Quick Start

### Installation complète
```bash
npm run install
```

### Lancer tout
```bash
npm run start
```

### Accéder à l'app
- Frontend : http://localhost:4200
- Auth Service : http://localhost:8081
- Engine Service : http://localhost:8080

## 🎯 Modules à la Loupe

### 1️⃣ Frontend (mj-front)
- **Tech** : Angular + TypeScript
- **Ce qu'il fait** : Interface utilisateur
- **Où travailler** : `mj-front/src/app/`
- **Port** : 4200

### 2️⃣ Auth Service (mj-auth)
- **Tech** : Spring Boot + Java
- **Ce qu'il fait** : Authentification & utilisateurs
- **Où travailler** : `mj-auth/src/main/java/`
- **Port** : 8081

### 3️⃣ Engine (mj-moteur)
- **Tech** : Spring Boot + Java
- **Ce qu'il fait** : Sentiers & cartes 3D
- **Où travailler** : `mj-moteur/src/main/java/`
- **Port** : 8080

## 💡 Cas d'Usage Courants

### Je dois ajouter une fonctionnalité de login
→ Travailler sur **Frontend** (composant) + **Auth Service** (endpoint)

### Je dois créer une nouvelle API pour les sentiers
→ Travailler sur **Engine** (endpoint) + optionnellement **Frontend** (service)

### Je dois modifier la structure d'un utilisateur
→ Travailler sur **Auth Service** (entité, DB) + **Frontend** (formulaires)

### Je dois améliorer la visualisation 3D
→ Travailler sur **Frontend** (Mapbox) + **Engine** (data)

## 🔗 Communication Entre Services

```
Frontend (4200)
    ↓
    ├→ Auth Service (8081) : /api/auth/*
    └→ Engine (8080) : /api/trails/*

Auth Service (8081)
    ↓
    └→ Database

Engine (8080)
    ↓
    └→ Geospatial Database
```

## 🛠️ Commands par Module

```bash
# Frontend
npm run front:start
npm run front:build
npm run front:test

# Auth
npm run auth:start
npm run auth:test

# Engine
npm run moteur:start
npm run moteur:test

# Tous
npm run start        # Lance tout
npm run install      # Installe tout
```

## 🐳 Docker

```bash
npm run docker:build  # Build les images
npm run docker:up     # Lance les conteneurs
npm run docker:down   # Arrête et nettoie
npm run docker:logs   # Affiche les logs
```

## ❓ Besoin d'Aide ?

1. **Comprendre l'archi** → Lire `instructions.md`
2. **Sur un module spécifique** → Lire `[module].md`
3. **Problème de configuration** → Vérifier `Troubleshooting` dans `instructions.md`

## 🎓 Points Clés à Retenir

✅ Trois services = trois ports (4200, 8081, 8080)
✅ Frontend appelle Auth et Engine via APIs
✅ Auth et Engine sont indépendants
✅ Données géo sont en coordonnées WGS84
✅ Tokens JWT pour sécuriser les API
✅ Docker pour le déploiement

---

**Prêt à commencer ?** Allez voir `instructions.md` ! 🚀
