# Engine / Moteur (mj-moteur) - Instructions Détaillées

## 🚂 Vue d'ensemble

Le moteur est le cœur de l'application Mountain Journey. Il gère toute la logique métier pour les sentiers et la visualisation 3D.

## 🎯 Responsabilités

- Gestion des sentiers (CRUD)
- Traitement des données géospatiales
- Génération des cartes
- Calcul des itinéraires et des distances
- Visualisation 3D intégration
- Stockage des données géographiques

## 🛠️ Stack Technologique

- **Framework** : Spring Boot
- **Language** : Java
- **Build Tool** : Maven
- **Mapping** : Mapbox API
- **Geospatial** : Peut utiliser PostGIS, GeoTools, etc.
- **Database** : (À vérifier - PostgreSQL/PostGIS recommandé)

## 📂 Structure du Projet

```
mj-moteur/
├── src/main/java/
│   └── com/mountainjourney/
│       ├── controller/      # REST Endpoints
│       ├── service/         # Logique métier
│       ├── repository/      # Accès base de données
│       ├── model/           # Entités (Trail, Waypoint, etc.)
│       ├── dto/             # Data Transfer Objects
│       ├── mapper/          # Conversion entity <-> DTO
│       ├── util/            # Utilitaires (calculs géo)
│       └── config/          # Configurations
├── src/main/resources/
│   └── application.properties # Configuration app
├── pom.xml                  # Dépendances Maven
└── Dockerfile               # Docker config
```

## 🔌 Endpoints Principaux

### Trails
- `GET /api/trails` : Récupérer tous les sentiers
- `GET /api/trails/{id}` : Détails d'un sentier
- `POST /api/trails` : Créer un nouveau sentier
- `PUT /api/trails/{id}` : Modifier un sentier
- `DELETE /api/trails/{id}` : Supprimer un sentier

### Map & Visualization
- `GET /api/map/3d/{trailId}` : Récupérer données 3D d'un sentier
- `GET /api/map/geojson/{trailId}` : Récupérer GeoJSON du sentier
- `GET /api/map/elevation/{trailId}` : Profil d'élévation

### Search & Filter
- `GET /api/trails/search?name=...` : Rechercher sentiers
- `GET /api/trails/nearby?lat=...&lng=...&radius=...` : Sentiers proches

## 📊 Modèles de Données

### Trail
```
- id (PK)
- name
- description
- userId (FK) - créateur du sentier
- createdAt
- updatedAt
- difficulty (facile, moyen, difficile)
- length (en km)
- elevationGain (en m)
- waypoints (relation 1:N)
- tags (relation N:N)
```

### Waypoint (Point de passage)
```
- id (PK)
- trailId (FK)
- latitude
- longitude
- altitude
- order (position dans la séquence)
- description
```

### Tag
```
- id (PK)
- name (mountain, forest, lake, etc.)
- trails (relation N:N)
```

## 🗺️ Données Géospatiales

L'application utilise des coordonnées :
- **Latitude/Longitude** : WGS84 (EPSG:4326)
- **Format** : Degrés décimaux (ex: 45.5017, 7.1092)

Peut utiliser des bibliothèques comme :
- **GeoTools** : Traitement géospatial
- **PostGIS** : Extension PostgreSQL pour données géo

## 📐 Calculs Couramment Utilisés

- **Distance entre deux points** : Formule de Haversine
- **Distance totale d'un sentier** : Somme des segments
- **Élévation** : Différence d'altitude
- **Pente** : (élévation / distance) * 100

## 🚀 Commands

```bash
npm run moteur:install  # Maven clean install
npm run moteur:start    # Démarrage du service (port 8080)
npm run moteur:test     # Tests unitaires
```

## ⚙️ Configuration

Le fichier `application.properties` contient :
- Port du service (8080)
- Configuration base de données PostGIS
- Clé API Mapbox
- Configuration logging

Exemple :
```properties
server.port=8080
spring.datasource.url=jdbc:postgresql://localhost:5432/mountain_journey
spring.datasource.username=postgres
spring.datasource.password=password
spring.jpa.hibernate.ddl-auto=validate
mapbox.api.key=your-mapbox-key
```

## 🔄 Flux Typique

1. Frontend demande la liste des sentiers : `GET /api/trails`
2. Engine retourne la liste depuis la DB
3. Frontend affiche les sentiers sur la carte
4. Utilisateur clique sur un sentier
5. Frontend demande les détails : `GET /api/trails/{id}`
6. Engine retourne trail + waypoints + 3D data
7. Frontend affiche la visualisation 3D avec Mapbox

## 🌐 Intégration Mapbox

- Mapbox fournit les cartes et les fonctionnalités 3D
- L'engine expose les données au format GeoJSON
- Le frontend utilise Mapbox GL JS pour l'affichage
- Les coordonnées doivent être en WGS84

## 🐛 Points d'Attention

- Vérifier que PostGIS est installé si utilisé
- Vérifier que les coordonnées sont en WGS84
- Vérifier que les waypoints sont ordonnés correctement
- Vérifier que les calculs de distance sont corrects
- Vérifier que l'API Mapbox key est configurée
- Gérer les performances pour les grands sentiers
- Vérifier la validité des coordonnées géographiques
