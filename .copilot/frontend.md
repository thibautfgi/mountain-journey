# Frontend (mj-front) - Instructions Détaillées

## 📱 Vue d'ensemble

Le frontend est une application **Angular** qui gère l'interface utilisateur pour Mountain Journey.

## 🎯 Responsabilités

- Affichage des sentiers sur une carte interactive (Mapbox)
- Création et édition de nouveaux sentiers
- Authentification utilisateur
- Gestion du profil utilisateur
- Visualisation 3D des cartes

## 🛠️ Stack Technologique

- **Framework** : Angular 15+
- **Language** : TypeScript
- **Styling** : CSS/SCSS
- **HTTP** : HttpClient
- **Mapping** : Mapbox GL JS
- **Build Tool** : Angular CLI

## 📂 Structure du Projet

```
mj-front/
├── src/
│   ├── app/
│   │   ├── components/     # Composants réutilisables
│   │   ├── pages/          # Pages principales
│   │   ├── services/       # Services pour API calls
│   │   ├── guards/         # Route guards (auth, etc.)
│   │   ├── models/         # Interfaces TypeScript
│   │   └── app.module.ts   # Module racine
│   ├── assets/             # Images, icons, etc.
│   ├── environments/       # Configuration par env
│   └── main.ts             # Point d'entrée
├── angular.json            # Configuration Angular
├── tsconfig.json           # Configuration TypeScript
├── proxy.conf.json         # Proxy pour les APIs
└── package.json            # Dépendances npm
```

## 🔌 Services Principaux

### AuthService
- Login/Register des utilisateurs
- Gestion des tokens JWT
- Vérification de l'authentification
- Stockage des credentials

### TrailService
- Récupération des sentiers
- Création/Modification de sentiers
- Suppression de sentiers
- Récupération des détails d'un sentier

### MapService
- Gestion de la carte Mapbox
- Affichage des sentiers
- Interaction avec la carte 3D

## 🚀 Commands

```bash
npm run front:start      # Démarrage dev server
npm run front:build      # Build production
npm run front:test       # Tests unitaires
npm run front:lint       # Linting (si configuré)
```

## 🔗 Configuration Proxy

Le fichier `proxy.conf.json` redirige les appels API vers les services backend :

```json
{
  "/api/auth": {
    "target": "http://localhost:8081",
    "pathRewrite": { "^/api/auth": "" }
  },
  "/api/trails": {
    "target": "http://localhost:8080",
    "pathRewrite": { "^/api/trails": "" }
  }
}
```

## 🔐 Authentification

- Login/Register page accessible sans auth
- Route guards pour protéger les pages
- Token stocké dans localStorage
- Header Authorization inclus dans les requêtes

## 🎨 Composants Importants

- `MapComponent` : Affichage de la carte Mapbox
- `TrailListComponent` : Liste des sentiers
- `TrailDetailComponent` : Détail d'un sentier
- `LoginComponent` : Page de login
- `ProfileComponent` : Profil utilisateur

## ⚙️ Environnements

- **Development** : `src/environments/environment.ts`
- **Production** : `src/environments/environment.prod.ts`

## 🐛 Points d'Attention

- Vérifier les CORS headers du backend
- Vérifier que les ports (8080, 8081) sont corrects dans proxy.conf.json
- Vérifier que Mapbox API key est configurée
- Vérifier que les tokens JWT sont valides
