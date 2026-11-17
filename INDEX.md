# 📚 INDEX - Fichiers de Migration

## 🚀 PAR OÙ COMMENCER ?

### Pour les Pressés ⚡
1. **Lire** `QUICK_START.md` (3 min)
2. **Exécuter** Option A (Docker) ou B (Local)
3. **Tester** avec les commandes curl

### Pour les Prudents 🧐
1. **Lire** `MIGRATION_GUIDE.md` complètement
2. **Lire** `TEST_CHECKLIST.md`
3. **Exécuter** et **valider** chaque étape

### Pour les Curieux 🔍
1. **Lire** `COMPLETION_REPORT.md` (statistiques)
2. **Lire** `RÉSUMÉ_MIGRATION.md` (points clés)
3. **Explorer** les scripts SQL et code Java

---

## 📖 GUIDE DE LECTURE

### 1️⃣ Documentation Rapide

| Fichier | Durée | Contenu |
|---------|-------|---------|
| `QUICK_START.md` | 5 min | 2 options pour démarrer immédiatement |
| `RÉSUMÉ_MIGRATION.md` | 10 min | Points clés et architecture |

### 2️⃣ Documentation Complète

| Fichier | Durée | Contenu |
|---------|-------|---------|
| `MIGRATION_GUIDE.md` | 30 min | Setup local/docker, troubleshooting, rollback |
| `TEST_CHECKLIST.md` | 20 min | 6 phases de test avec commandes exact |
| `COMPLETION_REPORT.md` | 15 min | Statistiques, commits, liste des changements |

### 3️⃣ Documentation de Référence

| Fichier | Usage |
|---------|-------|
| `MIGRATION_PLAN.md` | Aperçu du plan |
| `.copilot/instructions.md` | Context du projet pour Copilot |

---

## 🔧 FICHIERS TECHNIQUES

### Scripts SQL (Auto-générés par init scripts)

**`mj-auth/src/main/resources/init-auth.sql`**
```
Crée:
├─ users (User_Id, User_Email, User_Password)
├─ roles (Role_Id, Role_Name)
└─ user_roles (FK relations)
```

**`mj-moteur/src/main/resources/init-moteur.sql`**
```
Crée:
├─ image (Image_Id, Image_Name, Image_Data)
├─ map (Map_Id, User_Id[SIMPLE, PAS FK!], Image_Id)
├─ gpx (Gpx_Id, Map_Id, Gpx_Content)
└─ mark (Mark_Id, Map_Id, Mark_Lat, Mark_Lon)
```

### Scripts Setup Automatisés

**`setup-local-db.ps1`** (Windows)
- Crée les 2 BDD automatiquement
- Exécute les init scripts
- Affiche connection strings

**`setup-local-db.sh`** (Linux/Mac)
- Équivalent Linux du script PowerShell

**`cleanup-db.sh`**
- Supprime les BDD de migration
- Pour rollback si besoin

### Configuration

**Local Development:**
- `mj-auth/src/main/resources/application.properties`
  - URL: `jdbc:postgresql://localhost:5432/mj_auth_db`
  
- `mj-moteur/src/main/resources/application.properties`
  - URL: `jdbc:postgresql://localhost:5432/mj_data_db`

**Docker:**
- `mj-auth/src/main/resources/application-docker.properties`
  - URL: `jdbc:postgresql://mj-auth-db:5432/mj_auth_db`
  
- `mj-moteur/src/main/resources/application-docker.properties`
  - URL: `jdbc:postgresql://mj-data-db:5432/mj_data_db`

**Orchestration:**
- `docker-compose.yml`
  - Service: `mj-auth-db` (port 5433)
  - Service: `mj-data-db` (port 5434)
  - Service: `mj-auth` (port 8081)
  - Service: `mj-moteur` (port 8080)
  - Service: `mj-front` (port 4200)

---

## 🔄 CODE MODIFIÉ

### Supprimé
- `mj-moteur/.../entity/User.java` ❌
- `mj-moteur/.../repository/UserRepository.java` ❌

### Modifié
- `mj-moteur/.../entity/Map.java`
  - `private User user;` → `private Integer userId;`
  
- `mj-moteur/.../service/MapService.java`
  - `createMap(String userEmail)` → `createMap(Integer userId)`

---

## 🎯 Checklist Rapide

- [ ] Lire QUICK_START.md
- [ ] Choisir Option A (Docker) ou B (Local)
- [ ] Exécuter le setup
- [ ] Vérifier les BDD: `psql -U postgres -c "\l" | grep mj_`
- [ ] Lancer les services
- [ ] Exécuter les tests curl
- [ ] ✅ Migration validée!

---

## 📋 COMMITS EFFECTUÉS

```
1. docs: create Copilot instructions for project documentation
2. refactor: separate auth and data databases (MAIN)
3. docs: add migration summary and completion status
4. docs: add comprehensive testing checklist
5. docs: add completion report
6. docs: add quick start guide
```

---

## 🆘 Besoin d'Aide ?

| Problème | Consulte |
|----------|----------|
| **Où commencer ?** | QUICK_START.md |
| **Erreur pendant setup ?** | MIGRATION_GUIDE.md → Troubleshooting |
| **Comment valider ?** | TEST_CHECKLIST.md |
| **Statistiques des changements ?** | COMPLETION_REPORT.md |
| **Comprendre la nouvelle archi ?** | RÉSUMÉ_MIGRATION.md |
| **Context du projet ?** | .copilot/instructions.md |

---

## 📊 Structure Finale

```
mountain-journey/
│
├── 📚 Documentation
│   ├── QUICK_START.md ⭐ (START HERE)
│   ├── MIGRATION_GUIDE.md
│   ├── TEST_CHECKLIST.md
│   ├── COMPLETION_REPORT.md
│   ├── RÉSUMÉ_MIGRATION.md
│   └── MIGRATION_PLAN.md
│
├── 🔧 Scripts
│   ├── setup-local-db.ps1 (Windows)
│   ├── setup-local-db.sh (Linux/Mac)
│   └── cleanup-db.sh (Rollback)
│
├── 🐳 Docker
│   └── docker-compose.yml (2 BDD + 5 services)
│
├── 🔐 Auth Service (mj-auth)
│   └── src/main/resources/
│       ├── init-auth.sql
│       ├── application.properties
│       └── application-docker.properties
│
├── 🚂 Engine Service (mj-moteur)
│   ├── src/main/java/.../entity/Map.java (modifié)
│   ├── src/main/java/.../service/MapService.java (modifié)
│   └── src/main/resources/
│       ├── init-moteur.sql
│       ├── application.properties
│       └── application-docker.properties
│
└── 📝 Frontend & Config
    └── (Pas de changement pour le frontend)
```

---

## ✨ RÉSUMÉ EN 1 PHRASE

**De 1 BDD partagée (mountain_journey) à 2 BDD indépendantes (mj_auth_db + mj_data_db) pour vraie architecture microservices! 🎉**

---

**Prêt(e) ? Clique sur QUICK_START.md ! 🚀**

