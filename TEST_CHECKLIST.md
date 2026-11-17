# 🧪 Checklist de Test - Migration BDD

## Phase 1 : Setup Local (Windows)

### Prérequis
- [ ] PostgreSQL installé
- [ ] `psql` dans le PATH
- [ ] Terminal PowerShell/CMD avec accès à `psql`

### Étapes
```powershell
# 1. Exécuter le script de setup
.\setup-local-db.ps1

# Résultat attendu:
# ✅ Bases de données créées et initialisées!
# 📝 Résumé:
#    Host: localhost
#    Auth DB: mj_auth_db
#    Data DB: mj_data_db
```

- [ ] Script exécuté sans erreur
- [ ] Messages de succès affichés

### Vérification BDD
```powershell
# Vérifier que les BDD existent
psql -U postgres -c "\l" | findstr mj_

# Résultat attendu:
# mj_auth_db  | mj_user | UTF8     | ...
# mj_data_db  | mj_user | UTF8     | ...
```

- [ ] `mj_auth_db` présente
- [ ] `mj_data_db` présente

```powershell
# Vérifier les tables dans mj_auth_db
psql -U postgres -d mj_auth_db -c "\dt"

# Résultat attendu:
# public | roles      | table | ...
# public | user_roles | table | ...
# public | users      | table | ...
```

- [ ] Table `users` existante
- [ ] Table `roles` existante
- [ ] Table `user_roles` existante

```powershell
# Vérifier les tables dans mj_data_db
psql -U postgres -d mj_data_db -c "\dt"

# Résultat attendu:
# public | gpx   | table | ...
# public | image | table | ...
# public | map   | table | ...
# public | mark  | table | ...
```

- [ ] Table `map` existante (sans User entity!)
- [ ] Table `mark` existante
- [ ] Table `gpx` existante
- [ ] Table `image` existante

---

## Phase 2 : Services Locaux (npm run start)

### Lancement
```bash
npm run start
# Ou individuellement en 3 terminals:
npm run auth:start    # Terminal 1 - port 8081
npm run moteur:start  # Terminal 2 - port 8080
npm run front:start   # Terminal 3 - port 4200
```

- [ ] `npm run auth:start` démarre sans erreur
- [ ] `npm run moteur:start` démarre sans erreur
- [ ] `npm run front:start` démarre sans erreur

### Vérification Services

#### Auth Service (Port 8081)
```bash
curl http://localhost:8081/actuator/health
# Résultat attendu: {"status":"UP"}
```

- [ ] Auth répond sur localhost:8081
- [ ] Status = "UP"

#### Engine Service (Port 8080)
```bash
curl http://localhost:8080/actuator/health
# Résultat attendu: {"status":"UP"}
```

- [ ] Engine répond sur localhost:8080
- [ ] Status = "UP"

#### Frontend (Port 4200)
```
Ouvrir http://localhost:4200 dans le navigateur
```

- [ ] Frontend charge
- [ ] Pas d'erreur dans la console (F12)
- [ ] Page d'accueil visible

### Vérification Logs
```bash
# Terminal séparé (si services lancés avec npm run start)
npm run docker:logs
```

- [ ] Pas d'erreur dans les logs de auth
- [ ] Pas d'erreur dans les logs de moteur
- [ ] Pas d'erreur dans les logs de front

---

## Phase 3 : Tests Fonctionnels

### Test 1: Registration
```bash
curl -X POST http://localhost:8081/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "userEmail": "test@example.com",
    "userPassword": "Password123",
    "userFirstName": "Test",
    "userLastName": "User"
  }'

# Résultat attendu: 201 ou 200 (créé ou ok)
```

- [ ] Réponse 2xx reçue
- [ ] Token/Message de succès reçu

### Test 2: Login
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "userEmail": "test@example.com",
    "userPassword": "Password123"
  }'

# Résultat attendu: 
# {
#   "token": "eyJhbGc...",
#   "user": { ... }
# }
```

- [ ] Réponse 200 reçue
- [ ] Token reçu (commence par "eyJhbGc...")
- [ ] Utilisateur retourné

### Test 3: Get User
```bash
curl http://localhost:8081/api/auth/user/1 \
  -H "Authorization: Bearer <TOKEN_REÇU_AU_LOGIN>"

# Résultat attendu: Données utilisateur
```

- [ ] Réponse 200 reçue
- [ ] Données utilisateur retournées

### Test 4: Créer une Carte (Map)
```bash
curl -X POST http://localhost:8080/api/maps \
  -H "Authorization: Bearer <TOKEN_REÇU_AU_LOGIN>" \
  -H "Content-Type: application/json" \
  -d '{
    "mapName": "Mont Blanc",
    "mapDescription": "Sentier vers le sommet",
    "mapRating": 5,
    "mapTotalDistance": 15
  }'

# Résultat attendu: Map créée
```

- [ ] Réponse 201 (created)
- [ ] Map ID retourné
- [ ] User_Id correspondant à l'utilisateur

### Test 5: Lister les Cartes
```bash
curl http://localhost:8080/api/maps \
  -H "Authorization: Bearer <TOKEN_REÇU_AU_LOGIN>"

# Résultat attendu: Tableau de maps
```

- [ ] Réponse 200
- [ ] Tableau retourné
- [ ] La map créée en Test 4 dans la liste

---

## Phase 4 : Tests Docker

### Build & Démarrage
```bash
npm run docker:down      # Nettoyer anciens conteneurs
npm run docker:build     # Build les images
npm run docker:up        # Lancer tous les services

# Attendre ~30 secondes pour que tout démarre
```

- [ ] Build réussit
- [ ] Conteneurs lancent
- [ ] Pas d'erreur dans la sortie

### Vérification Conteneurs
```bash
docker ps

# Résultat attendu:
# CONTAINER ID | IMAGE               | STATUS
# ...          | mountain-journey... | Up ...
# ...          | mj-auth-db          | Up ...
# ...          | mj-data-db          | Up ...
# ...          | mj-auth             | Up ...
# ...          | mj-moteur           | Up ...
# ...          | mj-front            | Up ...
```

- [ ] `mj-auth-db` up
- [ ] `mj-data-db` up
- [ ] `mj-auth` up
- [ ] `mj-moteur` up
- [ ] `mj-front` up

### Logs Docker
```bash
npm run docker:logs

# Vérifier qu'il n'y a pas d'erreur
```

- [ ] Pas d'erreur dans auth logs
- [ ] Pas d'erreur dans moteur logs
- [ ] Services "ready" ou "started"

### Tests Docker (Mêmes Tests Qu'en Phase 3)
Répéter Tests 1-5 en remplaçant `localhost` par l'IP/hostname du serveur Docker si nécessaire

- [ ] Test 1: Registration OK
- [ ] Test 2: Login OK
- [ ] Test 3: Get User OK
- [ ] Test 4: Créer Map OK
- [ ] Test 5: Lister Maps OK

### Accès Frontend Docker
```
Ouvrir http://localhost:4200 dans le navigateur
```

- [ ] Frontend charge
- [ ] Peut login avec les credentials de Test 1-2
- [ ] Peut créer une carte
- [ ] Peut voir les cartes

---

## Phase 5 : Données Persistées

### Vérifier PostgreSQL Local
```bash
# Vérifier les données dans mj_auth_db
psql -U postgres -d mj_auth_db -c "SELECT * FROM users;"

# Résultat attendu: utilisateur créé en Test 1
```

- [ ] User "test@example.com" présent

```bash
# Vérifier les données dans mj_data_db
psql -U postgres -d mj_data_db -c "SELECT * FROM map;"

# Résultat attendu: map créée en Test 4
```

- [ ] Map "Mont Blanc" présente
- [ ] User_Id correspond

---

## Phase 6 : Rollback & Cleanup (Si besoin)

### Nettoyer Docker
```bash
npm run docker:down
```

- [ ] Conteneurs arrêtés
- [ ] Volumes nettoyés

### Nettoyer BDD Local
```bash
bash cleanup-db.sh
# Répondre "oui" quand demandé
```

- [ ] BDD mj_auth_db supprimée
- [ ] BDD mj_data_db supprimée

---

## 📊 Résultat Final

### ✅ Si Tout Passe
```
✅ Setup local réussi
✅ Services locaux démarrent
✅ Tests fonctionnels passent
✅ Docker fonctionne
✅ Données persistées correctement
✅ Migration = SUCCÈS! 🎉
```

### ⚠️ Si Quelque Chose Échoue

| Phase | Erreur | Action |
|-------|--------|--------|
| 1 | BDD non créée | Vérifier que PostgreSQL est accessible |
| 2 | Service ne démarre pas | Vérifier les logs `npm run docker:logs` |
| 3 | API retourne 500 | Vérifier que les BDD sont connectées |
| 4 | Docker ne build pas | Vérifier les Dockerfile |
| 5 | Données manquantes | Vérifier que init-auth.sql et init-moteur.sql ont été executés |

Consulte `MIGRATION_GUIDE.md` → Troubleshooting pour plus d'aide.

---

## 📝 Notes

- **Ne pas omettre** les tests docker - c'est critique pour le déploiement
- **Garder les logs** si erreurs pour troubleshooting
- **Tester progressivement** : phase 1 → phase 2 → etc.

---

**Bonne chance avec les tests! 🚀**

