# 🚀 Plan de Migration : Séparation des BDD

**Objectif** : Séparer `mountain_journey` en 2 BDD indépendantes
- `mj_auth_db` : Données utilisateurs (Auth Service)
- `mj_data_db` : Données sentiers (Engine Service)

## 📋 Étapes de Migration

### Phase 1 : Préparation ✅
- [x] Identifier les 2 BDD
- [x] Explorer la structure actuelle
- [ ] Créer les scripts SQL

### Phase 2 : Scripts SQL
- [ ] Créer `mj_auth_db` avec table users
- [ ] Créer `mj_data_db` avec tables maps, marks, gpx, image
- [ ] Supprimer la FK User du moteur

### Phase 3 : Code Java
- [ ] Modifier entité User du moteur → userId simple Integer
- [ ] Modifier Map.java (retirer @ManyToOne User)
- [ ] Modifier repositories si nécessaire

### Phase 4 : Configuration
- [ ] Mettre à jour application.properties (dev local)
- [ ] Mettre à jour application-docker.properties
- [ ] Mettre à jour docker-compose.yml

### Phase 5 : Test & Validation
- [ ] Tester localement (dev)
- [ ] Tester avec Docker
- [ ] Vérifier les migrations données

---

## 🗂️ Fichiers à Modifier

### SQL & Docker
- [ ] `.../mj-auth/init-auth.sql` (CRÉER)
- [ ] `.../mj-moteur/init-moteur.sql` (CRÉER)
- [ ] `docker-compose.yml` (MODIFIER)

### Java - mj-auth
- [ ] `application.properties` (MODIFIER)
- [ ] `application-docker.properties` (MODIFIER)

### Java - mj-moteur
- [ ] `src/main/java/entity/User.java` (MODIFIER)
- [ ] `src/main/java/entity/Map.java` (MODIFIER)
- [ ] `src/main/resources/init.sql` (MODIFIER → renommer init-moteur.sql)
- [ ] `application.properties` (MODIFIER)
- [ ] `application-docker.properties` (MODIFIER)

---

## 🔄 Architecture Finale

```
PostgreSQL Instance
├── mj_auth_db
│   ├── users (créée par auth-service)
│   └── roles (si existe)
│
└── mj_data_db
    ├── map (User_Id = INTEGER, pas de FK)
    ├── marks
    ├── gpx
    └── image
```

---

## 🚨 Points Critiques

⚠️ **Data Migration** : Si des données existent, il faudra les migrer
⚠️ **Timing** : Faire le changement quand la BDD est "propre"
✅ **Rollback** : Garder les scripts de backup
✅ **Testing** : Tester chaque service indépendamment

---

Prêt ? On y va ! 🚀
