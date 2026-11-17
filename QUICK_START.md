# ⚡ Quick Start - Tester la Migration Maintenant

**Choisis ta voie et go! 🚀**

---

## 🐳 Option A : DOCKER (Recommandé pour commencer)

Le plus simple. Pas besoin de PostgreSQL local.

```bash
# 1. Nettoyer les anciens conteneurs
npm run docker:down

# 2. Rebuild avec la nouvelle config
npm run docker:build

# 3. Lancer tout
npm run docker:up

# 4. Attendre ~30 secondes

# 5. Vérifier que tout est up
docker ps
```

✅ Si tout est green : C'est bon!

**Accès :**
- Frontend: http://localhost:4200
- Auth API: http://localhost:8081
- Engine API: http://localhost:8080

---

## 💻 Option B : LOCAL (Si tu aimes configurer)

Besoin d'une PostgreSQL locale qui tourne.

### Étape 1 : Setup des BDD
```powershell
# Windows
.\setup-local-db.ps1

# Linux/Mac
bash setup-local-db.sh
```

✅ Vérifier: `psql -U postgres -c "\l" | grep mj_`

### Étape 2 : Lancer les services
```bash
npm run start

# Ou 3 terminals séparés:
npm run auth:start    # Terminal 1
npm run moteur:start  # Terminal 2
npm run front:start   # Terminal 3
```

✅ Vérifier: Pas d'erreurs dans les logs

### Étape 3 : Tester
```bash
# Health checks
curl http://localhost:8081/actuator/health
curl http://localhost:8080/actuator/health
```

✅ Vérifier: `{"status":"UP"}`

---

## 🧪 Quick Test (Rapide)

### Test 1 : Register
```bash
curl -X POST http://localhost:8081/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "userEmail": "test@test.com",
    "userPassword": "Test123",
    "userFirstName": "John",
    "userLastName": "Doe"
  }'
```
✅ Réponse: 2xx (created/ok)

### Test 2 : Login
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "userEmail": "test@test.com",
    "userPassword": "Test123"
  }'
```
✅ Réponse: Token reçu (commence par eyJhb...)

### Test 3 : Créer une carte (remplace TOKEN)
```bash
TOKEN="<token_reçu_au_login>"

curl -X POST http://localhost:8080/api/maps \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "mapName": "Mont Blanc",
    "mapDescription": "Sentier",
    "mapRating": 5,
    "mapTotalDistance": 15
  }'
```
✅ Réponse: Map créée (201)

### Test 4 : Lister les cartes
```bash
curl http://localhost:8080/api/maps \
  -H "Authorization: Bearer $TOKEN"
```
✅ Réponse: Tableau avec ta carte

---

## ✅ Si Tout Fonctionne

**Bravo! La migration est un succès! 🎉**

Prochaines actions:
1. Lire `MIGRATION_GUIDE.md` pour plus de détails
2. Consulter `TEST_CHECKLIST.md` pour validation complète
3. Faire un git push

---

## ⚠️ Si Ça Bloque

| Erreur | Vérif |
|--------|-------|
| **Port en conflit** | `docker ps` ou `netstat -ano` |
| **BDD manquante** | Réexécuter setup-local-db.ps1 |
| **Connection refused** | PostgreSQL lancé? `psql --version` |
| **Service ne démarre pas** | Logs: `npm run docker:logs` |
| **API répond 500** | BDD connectée? Vérifier properties |

Voir `MIGRATION_GUIDE.md` → **Troubleshooting** pour l'aide complète.

---

## 📊 Vérifier que les BDD Sont Bien Séparées

```bash
# Terminal
psql -U postgres

# Une fois connecté:
\l
# Tu dois voir:
# mj_auth_db  | ...
# mj_data_db  | ...

# Vérifier qu'il n'y a PAS "mountain_journey" listée
```

✅ Si oui: Architecture correcte!

---

**C'est parti! 🚀 Choisis ton option (Docker OU Local) et go!**

