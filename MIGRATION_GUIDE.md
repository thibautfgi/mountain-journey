# 🚀 Guide Complet de Migration - Séparation des BDD

## 📋 Résumé des Changements

Cette migration sépare la base de données commune en 2 bases distinctes:
- ✅ `mj_auth_db` : Données d'authentification (users, roles)
- ✅ `mj_data_db` : Données de sentiers (maps, marks, gpx, images)

---

## ✅ Changements Effectués

### 1. Scripts SQL Créés

#### `mj-auth/src/main/resources/init-auth.sql`
- Table `users` (User_Id, User_Email, User_Password, etc.)
- Table `roles` (pour RBAC futur)
- Table `user_roles` (mapping many-to-many)
- Indexes pour performance

#### `mj-moteur/src/main/resources/init-moteur.sql`
- Table `image` (images des sentiers)
- Table `map` (sentiers) - **User_Id est un simple INTEGER, pas de FK!**
- Table `gpx` (fichiers GPX)
- Table `mark` (points de passage)
- Indexes

### 2. Code Java Modifié

#### ✂️ Supprimé
- `mj-moteur/.../entity/User.java` - Plus besoin d'importer User du moteur
- `mj-moteur/.../repository/UserRepository.java` - Plus besoin de chercher des users

#### 🔧 Modifié
- `mj-moteur/.../entity/Map.java`
  - ❌ Avant: `@ManyToOne private User user;`
  - ✅ Après: `@Column private Integer userId;`

- `mj-moteur/.../service/MapService.java`
  - ❌ Avant: Recevait `String userEmail`, cherchait l'User
  - ✅ Après: Recevait `Integer userId` directement

### 3. Configuration Modifiée

#### Local (application.properties)

**mj-auth/src/main/resources/application.properties**
```properties
# AVANT
spring.datasource.url=jdbc:postgresql://localhost:5432/mountain_journey

# APRÈS
spring.datasource.url=jdbc:postgresql://localhost:5432/mj_auth_db
```

**mj-moteur/src/main/resources/application.properties**
```properties
# AVANT
spring.datasource.url=jdbc:postgresql://localhost:5432/mountain_journey

# APRÈS
spring.datasource.url=jdbc:postgresql://localhost:5432/mj_data_db
```

#### Docker (application-docker.properties)

Similaires, mais utilisent les noms de conteneurs Docker.

### 4. Docker Compose Restructuré

**Avant:**
```
1 conteneur BDD (mj-db)
├─ mountain_journey (1 BDD)
   ├─ users (partagée)
   ├─ map, marks, gpx, image
```

**Après:**
```
2 conteneurs BDD
├─ mj-auth-db:5433
│  └─ mj_auth_db (users, roles, user_roles)
│
└─ mj-data-db:5434
   └─ mj_data_db (map, marks, gpx, image)
```

---

## 🚀 Comment Appliquer la Migration

### Option A : Mode Docker (Recommandé pour commencer)

```bash
# 1. Nettoyer les anciens conteneurs
npm run docker:down

# 2. Reconstruire avec la nouvelle config
npm run docker:build

# 3. Lancer les nouveaux conteneurs
npm run docker:up

# 4. Vérifier que tout fonctionne
npm run docker:logs
```

✅ Docker va automatiquement:
- Créer 2 conteneurs BDD distincts
- Initialiser les 2 BDD avec les scripts SQL
- Lancer tous les services

### Option B : Mode Local (Développement)

#### ⚙️ Setup Initial des BDD

**Sur Windows:**
```powershell
.\setup-local-db.ps1
```

**Sur Linux/Mac:**
```bash
bash setup-local-db.sh
```

✅ Ce script:
- Crée `mj_auth_db`
- Crée `mj_data_db`
- Exécute les scripts SQL d'initialisation
- Affiche les connection strings

#### ▶️ Lancer les services

```bash
# Install (si première fois)
npm run install

# Lancer tout
npm run start
```

Ou individuellement:
```bash
npm run auth:start    # Terminal 1
npm run moteur:start  # Terminal 2
npm run front:start   # Terminal 3
```

---

## ✨ Points Cruciaux à Retenir

### 1️⃣ Deux BDD Indépendantes
```
mj_auth_db    ← User, Roles (Auth Service)
mj_data_db    ← Maps, Sentiers (Engine Service)
```

### 2️⃣ Pas de Clé Étrangère Cross-DB
```
❌ AVANT: Map.user (FK vers users table dans même BDD)
✅ APRÈS: Map.userId (Simple INTEGER, pas de FK)
```

**Pourquoi ?**
- Bases de données séparées = pas de FK possible
- Mais c'est OK! Chaque service valide ses données

### 3️⃣ Les Ports

```
PostgreSQL Local
├─ mj_auth_db  : localhost:5432/mj_auth_db
└─ mj_data_db  : localhost:5432/mj_data_db

PostgreSQL Docker
├─ mj-auth-db  : 5433 (exposé localement)
└─ mj-data-db  : 5434 (exposé localement)

Services
├─ mj-auth     : 8081
├─ mj-moteur   : 8080
└─ mj-front    : 4200
```

---

## 🧪 Tests de Validation

### Docker

```bash
# Vérifier que les BDD existent
docker exec mj-auth-db psql -U mj_user -d mj_auth_db -c "\dt"
docker exec mj-data-db psql -U mj_user -d mj_data_db -c "\dt"

# Vérifier la connexion des services
curl http://localhost:8081/actuator/health
curl http://localhost:8080/actuator/health
```

### Local

```bash
# Vérifier les BDD
psql -U postgres -c "\l" | grep mj_

# Vérifier les tables
psql -U postgres -d mj_auth_db -c "\dt"
psql -U postgres -d mj_data_db -c "\dt"

# Tester l'API
curl http://localhost:8081/api/auth/health
curl http://localhost:8080/api/trails
```

---

## 🔄 Migration des Données (Si tu as des données existantes)

Si tu avais des données dans `mountain_journey`, il faut les migrer:

```sql
-- Depuis la BDD mountain_journey (l'ancienne)

-- 1. Copier les users vers mj_auth_db
psql -d mj_auth_db -c "INSERT INTO users SELECT * FROM mountain_journey.users;"

-- 2. Copier les sentiers vers mj_data_db
psql -d mj_data_db -c "INSERT INTO map SELECT * FROM mountain_journey.map;"
psql -d mj_data_db -c "INSERT INTO marks SELECT * FROM mountain_journey.mark;"
psql -d mj_data_db -c "INSERT INTO gpx SELECT * FROM mountain_journey.gpx;"
psql -d mj_data_db -c "INSERT INTO image SELECT * FROM mountain_journey.image;"
```

---

## 🆘 Troubleshooting

| Problème | Solution |
|----------|----------|
| **Port 5433 déjà utilisé** | `docker ps` pour vérifier, puis `docker stop` si besoin |
| **Services ne trouvent pas la BDD** | Vérifier les connection strings dans application.properties |
| **Connection refused** | Vérifier que PostgreSQL est lancé et que les creds sont bons |
| **Tables manquantes** | Vérifier que init-auth.sql et init-moteur.sql ont été exécutés |
| **Auth Service ne démarre pas** | Vérifier les logs: `npm run docker:logs` |

---

## 🔙 Rollback (Si ça tourne mal)

```bash
# Nettoyer les BDD
bash cleanup-db.sh

# Revenir au code précédent
git revert HEAD

# Recréer la BDD mountain_journey original
psql -U postgres -c "CREATE DATABASE mountain_journey;"
psql -d mountain_journey -f ./mj-moteur/src/main/resources/init.sql
```

---

## 📊 Structure Finale

```
Mountain Journey
│
├── Frontend (mj-front) : 4200
│   └── Appelle API Auth + Engine
│
├── Auth Service (mj-auth) : 8081
│   └── BD: mj_auth_db
│       ├── users
│       ├── roles
│       └── user_roles
│
└── Engine Service (mj-moteur) : 8080
    └── BD: mj_data_db
        ├── map (avec User_Id simple)
        ├── marks
        ├── gpx
        └── image
```

---

## 💡 Prochaines Améliorations Possibles

✅ Fait : Séparation des BDD
⏳ À faire:
- Ajouter une validation d'userId dans le moteur (appel HTTP à Auth)
- Ajouter du caching pour les users
- Mettre en place des sagas pour transactions distribuées
- Event-driven architecture entre services

---

**La migration est maintenant terminée ! 🎉**

Besoin d'aide ? Consulte ce guide ou les fichiers dans `.copilot/`

