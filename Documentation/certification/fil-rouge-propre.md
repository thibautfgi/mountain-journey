# YNOV Informatique — Projet fil rouge global

**M2 Expert en Développement Full Stack**
**RNCP39583 — Expert en développement logiciel — Niveau 7**

## NOVA

**Plateforme SaaS cloud-native de pilotage d'opérations multi-sites**

Fil rouge annuel conçu pour articuler les enseignements M2 Full Stack, les productions évaluées par chaque enseignant et la constitution progressive de preuves mobilisables pour les 4 blocs du RNCP39583.

| Champ | Détail |
|-------|--------|
| Document | Périmètre |
| Version | 2026-2027 |
| Public | M2 Expert en Développement Full Stack |
| Certification cible | RNCP39583 — Expert en développement logiciel |
| Cours M2 Full Stack retenus | Coordination Front & Back (63 h) ; Dév avec Docker (28 h) ; Développer pour le cloud (63 h) ; Web services (63 h) |
| Principe | Un seul produit, enrichi à chaque cours ; une évaluation propre à chaque matière ; des preuves individuelles conservées tout au long de l'année. |

---

## 1. Finalité du fil rouge

NOVA n'est pas un simple projet de développement. Il est conçu comme un dossier professionnel continu : les étudiants cadrent une demande, conçoivent une architecture, développent un produit full stack, organisent le travail, déploient et exploitent le logiciel, puis démontrent sa maintenabilité. Le même produit devient ainsi le support des apprentissages M2 et un terrain de production de preuves pour le RNCP.

### 1.1 Règle pédagogique fondamentale

- Chaque enseignant n'évalue que les compétences réellement travaillées dans son cours, même si le livrable alimente plusieurs blocs RNCP.
- Le fil rouge prépare aux épreuves certificatives mais ne se substitue pas aux jurys RNCP : la validation du titre reste individuelle et bloc par bloc.
- Les productions d'équipe sont autorisées pour construire le produit, mais chaque étudiant doit conserver des preuves personnelles : commits, décisions, arbitrages, tests, tickets, journaux, démonstrations et éléments de documentation.
- Une compétence RNCP marquée éliminatoire fait l'objet d'un contrôle renforcé et d'une preuve identifiable.

### 1.2 Pourquoi un nouveau projet M2

Le scénario place les étudiants au niveau attendu d'un expert en développement logiciel : arbitrage d'architecture, contrats d'API, qualité et sécurité, cloud, déploiement, exploitation, pilotage et documentation. Le niveau de difficulté est volontairement supérieur à un projet CRUD classique.

### 1.3 Les 4 blocs de certification

| Bloc | Intitulé | Modalité à préparer dans NOVA |
|------|----------|-------------------------------|
| B1 | Cadrer un projet de développement d'applications logicielles | Oral 30 min : 20 min de présentation + 10 min d'échanges |
| B2 | Concevoir et développer des applications logicielles | Code source + dossier individuel de 30 pages maximum |
| B3 | Coordonner et piloter un projet de développement d'applications logicielles | Oral 45 min : 30 min de présentation + 15 min d'échanges et démonstration |
| B4 | Maintenir l'application logicielle en condition opérationnelle | Dossier individuel de 20 pages maximum |

> **Règle de validation à intégrer dans l'accompagnement :** un bloc est validé si au moins 50 % de ses compétences sont acquises et si aucune compétence éliminatoire n'est évaluée non acquise.

---

## 2. Scénario professionnel NOVA

Le commanditaire fictif, **NOVA Services**, exploite 38 sites et environ 900 collaborateurs. Ses équipes terrain gèrent des interventions techniques, incidents, équipements, demandes clients et engagements de service avec plusieurs outils hétérogènes. La direction souhaite remplacer cet ensemble par une plateforme SaaS unifiée, accessible sur navigateur, exposant des API sécurisées et déployable dans le cloud.

### 2.1 Besoin métier

- Centraliser clients, sites, équipements, contrats et interventions.
- Permettre la création, l'affectation, le suivi et la clôture d'une intervention avec pièces jointes et historique.
- Fournir un portail client avec visibilité sur les tickets, SLA et indicateurs.
- Exposer des API versionnées pour des partenaires et applications tierces.
- Supporter plusieurs organisations (multi-tenant) avec isolation logique des données.
- Mettre en place une gestion des rôles et permissions : administrateur, responsable, technicien, client et support.
- Rendre la solution accessible, sécurisée, testable, observable, déployable et maintenable.
- Prévoir une croissance de 900 à 10 000 utilisateurs et une ouverture internationale.

### 2.2 Contraintes imposées

| Dimension | Contrainte de projet |
|-----------|----------------------|
| Architecture | Front et back découplés ; API contractuelle ; architecture justifiée et documentée. |
| Qualité | Tests unitaires, intégration et fonctionnels ; stratégie de recette ; gestion des régressions. |
| Sécurité | Authentification, autorisation, validation des entrées, secrets, journalisation et protection des API. |
| Accessibilité | Parcours essentiels utilisables au clavier et prise en compte explicite des situations de handicap. |
| DevOps | Dépôt Git, CI/CD, versionnement, environnements dev/test/staging/prod et procédure de rollback. |
| Docker | Environnement local reproductible et services multi-conteneurs via Compose. |
| Cloud | Déploiement cloud documenté ; scalabilité, performance, disponibilité, coûts et impact environnemental argumentés. |
| MCO | Supervision, alertes, anomalies, correctifs, dépendances, journal des versions et support. |

### 2.3 Événements injectés par les enseignants

Pour éviter un projet linéaire, des événements sont introduits au fil de l'année : changement d'une API partenaire, montée en charge, vulnérabilité sur une dépendance, panne d'un service, dérive budgétaire cloud, régression après livraison, demande d'accessibilité, incident client et conflit de contrat Front/Back. Les étudiants doivent diagnostiquer, arbitrer, documenter et corriger.

---

## 3. M2 Full Stack

Le présent fil rouge retient uniquement les fiches dont le champ Programme mentionne explicitement « Mastère2 Expert en Développement Full Stack 26-27 ».

| Cours | Volume | Apport au fil rouge | Blocs RNCP principalement nourris |
|-------|--------|---------------------|-----------------------------------|
| Coordination développement Front et Back | 63 h | Contrats d'API, intégration Front/Back, coordination, tests, performance, traçabilité, CI/CD multi-couches. | B2, B3 |
| Comprendre et développer avec Docker | 28 h | Conteneurisation, images, Compose, réseau, persistance, sécurité, reproductibilité des environnements. | B2, B4 |
| Développer pour le cloud | 63 h | Architecture cloud-native, déploiement, CI/CD, scalabilité, supervision, données cloud, traçabilité. | B1, B2, B4 |
| Web services | 63 h | REST, sécurité API, vulnérabilités, documentation, versioning, tests ; ouverture SOA/SOAP. | B1, B2 |

> **Important :** les pratiques CI/CD sont travaillées car elles sont explicitement attendues dans les fiches Coordination Front & Back, Docker et Développer pour le cloud, et dans le RNCP.

---

## 4. Cartographie exhaustive RNCP39583

*(ÉLIM. = compétence éliminatoire)*

### 4.1 B1

| Code | Compétence synthétisée | Statut | Preuve NOVA |
|------|------------------------|--------|-------------|
| C1.1.1 | Cartographier les acteurs, leurs rôles, implication et futurs utilisateurs | ÉLIM. | Cadrage NOVA, matrice parties prenantes |
| C1.1.2 | Analyser la demande, l'existant, attentes, exigences, enjeux et objectifs | | Interview commanditaire + note de cadrage |
| C1.2.1 | Cartographier opportunités et menaces, adhérences et impact environnemental | | SWOT + analyse d'impacts |
| C1.2.2 | Évaluer la faisabilité technique, fonctionnelle, contraintes et budget | ÉLIM. | Audit et étude de faisabilité |
| C1.2.3 | Cartographier les risques techniques et fonctionnels et définir des indicateurs | | Registre de risques et KPI |
| C1.3.1 | Réaliser une veille technique, technologique et réglementaire | | Dossier de veille argumenté |
| C1.3.2 | Comparer les solutions et sélectionner l'architecture technique en intégrant la sécurité | ÉLIM. | ADR + benchmark architecture |
| C1.4.1 | Évaluer la charge de travail à partir des fonctionnalités, exigences et contraintes | ÉLIM. | Backlog estimé + jours-homme |
| C1.4.2 | Estimer les coûts et construire le budget prévisionnel | | Budget projet + coût cloud |
| C1.5 | Modéliser une architecture maintenable, sécurisée, extensible et écoresponsable | | Schémas architecture + flux |
| C1.6 | Présenter et argumenter les décisions et axes de solution au client | ÉLIM. | Soutenance de cadrage |

### 4.2 B2

| Code | Compétence synthétisée | Statut | Preuve NOVA |
|------|------------------------|--------|-------------|
| C2.1.1 | Mettre en œuvre les environnements de déploiement et de test avec suivi qualité/performance | | Environnements reproductibles |
| C2.1.2 | Configurer l'intégration continue pour fusionner et tester régulièrement le code | | Pipeline CI |
| C2.2.1 | Concevoir un prototype répondant aux fonctionnalités, ergonomie, équipements et sécurité | ÉLIM. | Prototype fonctionnel |
| C2.2.2 | Développer un harnais de tests unitaires pour prévenir les régressions | ÉLIM. | Suite de tests + couverture |
| C2.2.3 | Développer un logiciel évolutif, sécurisé, accessible et conforme aux spécifications | ÉLIM. | Produit full stack |
| C2.2.4 | Déployer le logiciel et maintenir l'historique des versions | | Release + déploiement |
| C2.3.1 | Élaborer le cahier de recette et les scénarios de tests | ÉLIM. | Cahier de recette |
| C2.3.2 | Élaborer un plan de correction des bogues | | Backlog anomalies + priorisation |
| C2.4.1 | Rédiger la documentation technique et utilisateur | | Docs déploiement/utilisation/MAJ |

### 4.3 B3

| Code | Compétence synthétisée | Statut | Preuve NOVA |
|------|------------------------|--------|-------------|
| C3.1 | Planifier l'exécution, méthodologie, activités, ressources et responsabilités | ÉLIM. | Planning, RACI, backlog |
| C3.2.1 | Piloter l'avancement avec outils de suivi et indicateurs délai/qualité/coût | ÉLIM. | Dashboard projet |
| C3.2.2 | Arbitrer à partir des écarts et dérives constatés | | Journal d'arbitrages |
| C3.3.1 | Piloter l'équipe en adaptant management et communication | | Rituels + communication |
| C3.3.2 | Évaluer les besoins en compétences et définir leur développement | | Matrice compétences + plan |
| C3.4.1 | Rendre compte des évolutions, améliorations et validations du projet | | CR, jalons, indicateurs satisfaction |
| C3.4.2 | Démontrer la dernière version fonctionnelle au commanditaire | ÉLIM. | Démo finale |

### 4.4 B4

| Code | Compétence synthétisée | Statut | Preuve NOVA |
|------|------------------------|--------|-------------|
| C4.1.1 | Gérer les mises à jour des dépendances et composants | | Process dépendances |
| C4.1.2 | Concevoir supervision et alertes avec indicateurs pertinents | ÉLIM. | Monitoring + alerting |
| C4.2.1 | Consigner les anomalies avec un processus et les informations pertinentes | ÉLIM. | Registre anomalies |
| C4.2.2 | Créer et déployer un correctif selon le processus défini | | Hotfix démontré |
| C4.3.1 | Proposer des axes d'amélioration à partir du fonctionnement observé | | Plan amélioration |
| C4.3.2 | Établir le journal des versions et documenter les correctifs | ÉLIM. | CHANGELOG / releases |
| C4.3.3 | Collaborer avec le support pour résoudre les problèmes utilisateurs | | Cas support documenté |

---

## 5. Déroulé annuel du projet

| Phase | Mission | Blocs |
|-------|---------|-------|
| P0 — Lancement & cadrage | Créer l'équipe, comprendre le commanditaire, définir périmètre, acteurs, risques, faisabilité, architecture cible, charge et budget. | B1 |
| P1 — Contrats de services | Concevoir domaine, API, contrats Front/Back, sécurité, versioning et stratégie d'intégration. | B1/B2 |
| P2 — Prototype full stack | Développer les parcours critiques, tests, accessibilité, sécurité et documentation. | B2 |
| P3 — Environnement Docker | Rendre le projet reproductible : images, Compose, réseau, volumes, secrets et procédures. | B2/B4 |
| P4 — Cloud & livraison | Déployer, automatiser, instrumenter, mesurer performance/coûts, documenter les releases. | B1/B2/B4 |
| P5 — Pilotage & incidents | Mesurer l'avancement, arbitrer, traiter incidents, anomalies, changements et support. | B3/B4 |
| P6 — Stabilisation RNCP | Geler une version viable, constituer les preuves individuelles et préparer les 4 épreuves. | B1-B4 |

### 5.1 Rythme de travail

À la fin de chaque séquence de cours, l'enseignant déclenche une « mission NOVA ». L'étudiant ne repart pas de zéro : il applique immédiatement le contenu du cours sur le produit commun. Chaque mission se termine par un dépôt daté, une démonstration courte ou une soutenance technique, puis par une évaluation /20 propre à la matière.

### 5.2 Dossier de preuves individuel

- Lien vers les commits et pull requests significatifs.
- Captures ou exports des pipelines, tests, métriques et dashboards.
- ADR et décisions auxquelles l'étudiant a contribué.
- Tickets traités, anomalies corrigées et cas d'arbitrage.
- Compte rendu personnel : contexte, action, justification, résultat, recul critique.
- Correspondance explicite entre chaque preuve et le code RNCP visé.

---

## 6. Missions par cours

### 6.1 Coordination développement Front & Back — 63 h

#### MISSION NOVA 1 — Faire fonctionner une équipe produit multi-couches

**Objectifs issus du syllabus**

- Superviser la coordination entre Front et Back.
- Gérer les interdépendances techniques.
- Définir et documenter les interfaces API/contrats/spécifications.
- Mettre en place une chaîne d'intégration multi-couches.
- Garantir la qualité par tests unitaires, intégration et fonctionnels.
- Optimiser les performances des deux environnements.
- Résoudre les conflits techniques d'intégration.
- Documenter les processus et assurer la traçabilité.

**Consigne à donner aux étudiants**

> « Appliquez maintenant les acquis de ce cours au projet NOVA. Votre production doit être intégrée au dépôt commun, démontrable et traçable. Vous devez être capable d'expliquer personnellement vos choix, vos tests et les problèmes rencontrés. »

**Travaux obligatoires**

- Découper le produit en domaines et responsabilités Front/Back.
- Écrire un contrat OpenAPI avant implémentation pour les parcours critiques.
- Mettre en place règles de versioning, gestion des erreurs et conventions communes.
- Créer un workflow de pull request avec critères de revue et Definition of Done.
- Développer un parcours complet : création d'intervention → affectation → mise à jour → portail client.
- Ajouter tests unitaires et d'intégration Front/API et prouver la non-régression.
- Injecter une rupture de contrat API et organiser sa résolution sans casser la production.
- Mesurer au moins deux indicateurs de performance Front/Back et proposer une optimisation.

**Livrables évalués**

- Dossier d'architecture d'intégration Front/Back
- Spécification OpenAPI versionnée
- Matrice dépendances et responsabilités
- PR/revues + historique Git
- Jeux de tests et résultats
- Rapport incident d'intégration
- Mini démonstration du parcours critique

**Compétences RNCP auxquelles la mission contribue**

C1.5 ; C2.1.2 ; C2.2.1* ; C2.2.2* ; C2.2.3* ; C2.3.1* ; C2.4.1 ; C3.1* ; C3.2.1* ; C3.2.2 (* = compétence éliminatoire)

**Grille d'évaluation de la matière /20**

| Critère | Points | Attendu |
|---------|--------|---------|
| Architecture et contrats Front/Back | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Qualité de l'intégration et du code | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Tests et non-régression | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Coordination, Git, arbitrages et traçabilité | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Démonstration et justification technique | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |

**Questions de vérification individuelle**

- Que se passe-t-il si le contrat API change sans coordination ?
- Montrez une PR où vous avez identifié ou résolu un problème d'intégration.
- Pourquoi votre découpage des responsabilités est-il maintenable ?

### 6.2 Web services — 63 h

#### MISSION NOVA 2 — Construire une API publique robuste, versionnée et sécurisée

**Objectifs issus du syllabus**

- Appliquer les bonnes pratiques d'architecture et de design REST.
- Identifier menaces et vulnérabilités d'API.
- Repérer et corriger les points faibles.
- Développer de façon sécurisée.
- Comprendre le paradigme SOA et documenter les services.
- Prendre en compte architecture logique, gouvernance et conditions de succès.

**Consigne à donner aux étudiants**

> « Appliquez maintenant les acquis de ce cours au projet NOVA. Votre production doit être intégrée au dépôt commun, démontrable et traçable. Vous devez être capable d'expliquer personnellement vos choix, vos tests et les problèmes rencontrés. »

**Travaux obligatoires**

- Concevoir les ressources REST de NOVA et leurs responsabilités.
- Implémenter authentification/autorisation et contrôle d'accès par rôle/tenant.
- Définir validation des entrées, pagination, filtrage, codes HTTP et format d'erreur commun.
- Versionner l'API et définir une politique de compatibilité/dépréciation.
- Documenter l'API avec exemples, erreurs, sécurité et cas limites.
- Créer une batterie de tests API incluant cas nominaux, erreurs et contrôles d'autorisation.
- Réaliser une revue de sécurité API et corriger les vulnérabilités constatées.
- Comparer REST et une approche SOA/SOAP sur un besoin d'intégration imposé.

**Livrables évalués**

- OpenAPI complète
- Collection de tests API
- Rapport sécurité et correctifs
- Politique versioning/dépréciation
- Diagramme logique des services
- Comparatif REST/SOA-SOAP
- API fonctionnelle démontrable

**Compétences RNCP auxquelles la mission contribue**

C1.3.2* ; C1.5 ; C2.2.1* ; C2.2.2* ; C2.2.3* ; C2.3.1* ; C2.3.2 ; C2.4.1 (* = compétence éliminatoire)

**Grille d'évaluation de la matière /20**

| Critère | Points | Attendu |
|---------|--------|---------|
| Design REST et cohérence des services | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Sécurité et correction des vulnérabilités | 5 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Tests et robustesse | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Documentation/versioning | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Justification d'architecture et démonstration | 3 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |

**Questions de vérification individuelle**

- Pourquoi ce code HTTP et pas un autre ?
- Comment empêchez-vous un utilisateur d'un tenant d'accéder aux données d'un autre ?
- Montrez un test qui aurait détecté une régression réelle.

### 6.3 Comprendre et développer avec Docker — 28 h

#### MISSION NOVA 3 — Rendre NOVA reproductible et livrable

**Objectifs issus du syllabus**

- Comprendre architecture et cas d'usage Docker.
- Créer, gérer et déployer des conteneurs.
- Utiliser Docker Compose, réseau et persistance.
- Appliquer les bonnes pratiques de sécurisation.
- Intégrer Docker dans le workflow de développement et de déploiement.

**Consigne à donner aux étudiants**

> « Appliquez maintenant les acquis de ce cours au projet NOVA. Votre production doit être intégrée au dépôt commun, démontrable et traçable. Vous devez être capable d'expliquer personnellement vos choix, vos tests et les problèmes rencontrés. »

**Travaux obligatoires**

- Créer des Dockerfiles adaptés au Front et au Back avec builds reproductibles.
- Construire un docker-compose intégrant application, base de données et services nécessaires.
- Mettre en place volumes, healthchecks, réseaux et configuration par environnement.
- Ne stocker aucun secret dans l'image ni dans le dépôt.
- Optimiser taille des images et temps de build.
- Documenter démarrage, arrêt, initialisation, migration et sauvegarde/restauration.
- Démontrer la reconstruction complète de NOVA sur une machine vierge à partir du dépôt.

**Livrables évalués**

- Dockerfiles
- docker-compose.yml
- Fichiers d'exemple de configuration
- Procédure d'installation locale
- Preuves healthchecks/persistance
- Analyse sécurité et optimisation des images
- Démonstration reproductibilité

**Compétences RNCP auxquelles la mission contribue**

C2.1.1 ; C2.1.2 ; C2.2.3* ; C2.2.4 ; C2.4.1 ; C4.1.1 (* = compétence éliminatoire)

**Grille d'évaluation de la matière /20**

| Critère | Points | Attendu |
|---------|--------|---------|
| Qualité des images et Dockerfiles | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Orchestration Compose/réseau/persistance | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Sécurité et configuration | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Reproductibilité et fiabilité | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Documentation et démonstration | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |

**Questions de vérification individuelle**

- Pourquoi ce découpage d'images et de services ?
- Que devient la donnée si le conteneur est détruit ?
- Montrez comment vous empêchez l'exposition d'un secret.

### 6.4 Développer pour le cloud — 63 h

#### MISSION NOVA 4 — Passer du produit à un service cloud exploitable

**Objectifs issus du syllabus**

- Comprendre cloud et architectures cloud-native.
- Concevoir avec conteneurisation/serverless, scalabilité et performance.
- Déployer et superviser sur AWS, GCP ou Azure.
- Automatiser avec CI/CD.
- Intégrer données cloud et monitoring.
- Documenter déploiements et évolutions.

**Consigne à donner aux étudiants**

> « Appliquez maintenant les acquis de ce cours au projet NOVA. Votre production doit être intégrée au dépôt commun, démontrable et traçable. Vous devez être capable d'expliquer personnellement vos choix, vos tests et les problèmes rencontrés. »

**Travaux obligatoires**

- Comparer au moins deux architectures cloud possibles selon sécurité, coûts, performance, disponibilité et impact environnemental.
- Définir l'architecture cible et les responsabilités des services.
- Créer dev/staging/prod avec configuration et secrets séparés.
- Automatiser build, tests et déploiement ; définir rollback.
- Mettre en place logs, métriques, traces ou indicateurs permettant de diagnostiquer un incident.
- Définir SLI/SLO et seuils d'alerte sur les parcours critiques.
- Effectuer un test de montée en charge et proposer une stratégie de scalabilité.
- Produire une estimation de coût et une recommandation d'optimisation.
- Injecter une panne ou régression et démontrer détection, consignation, correction et nouvelle release.

**Livrables évalués**

- Benchmark cloud et ADR
- Architecture cloud cible
- Pipeline de livraison
- Application déployée
- Dashboard/alertes
- Rapport de charge/performance
- Estimation de coûts
- Fiche anomalie + hotfix + journal de version

**Compétences RNCP auxquelles la mission contribue**

C1.2.2* ; C1.3.2* ; C1.4.2 ; C1.5 ; C2.1.1 ; C2.1.2 ; C2.2.4 ; C4.1.2* ; C4.2.1* ; C4.2.2 ; C4.3.1 ; C4.3.2* (* = compétence éliminatoire)

**Grille d'évaluation de la matière /20**

| Critère | Points | Attendu |
|---------|--------|---------|
| Architecture cloud et faisabilité | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Automatisation et déploiement | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Observabilité, SLI/SLO et alertes | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Résilience, incident et versioning | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |
| Coûts, performance et justification | 4 | Preuve intégrée au projet, résultat démontrable et justification individuelle. |

**Questions de vérification individuelle**

- Quel signal vous permet de détecter une dégradation avant le client ?
- Comment revenez-vous à la version précédente ?
- Pourquoi cette architecture est-elle acceptable en coût, sécurité et scalabilité ?

---

## 7. Missions transversales nécessaires pour couvrir le RNCP

Les quatre cours techniques du ZIP couvrent fortement le Bloc 2 et une partie des Blocs 1 et 4. Le RNCP exige cependant également des preuves de cadrage, de chiffrage, de pilotage, de management, de satisfaction et de support. Ces activités sont donc intégrées au fil rouge comme exigences transversales du projet ; elles ne sont pas attribuées artificiellement à un cours dont le syllabus ne les prévoit pas.

| Mission | Production | Couverture |
|---------|------------|------------|
| T1 — Cadrage commanditaire | Cartographie parties prenantes, entretien de besoin, état de l'existant, SWOT, risques, veille, faisabilité, benchmark, charge, budget, architecture et argumentaire. | B1 complet |
| T2 — Pilotage projet | Méthodologie, planning, RACI, backlog, ressources, indicateurs délai/qualité/coût, suivi des écarts et arbitrages. | B3 C3.1 à C3.2.2 |
| T3 — Management | Styles de management, communication, matrice de compétences, prise en compte du handicap et plan de développement. | B3 C3.3.1-C3.3.2 |
| T4 — Relation commanditaire | CR d'avancement, jalons de validation, mesure de satisfaction et démonstration de la dernière version. | B3 C3.4.1-C3.4.2 |
| T5 — MCO & support | Dépendances, supervision, anomalies, hotfix, axes d'amélioration, changelog et cas de résolution avec support. | B4 complet |

### 7.1 Gouvernance des évaluations

Le responsable de filière peut faire contrôler ces productions lors de revues de jalon, tandis que les enseignants des quatre matières évaluent uniquement leur périmètre. Cette séparation évite qu'un enseignant de Docker soit, par exemple, chargé d'évaluer la compétence de management C3.3.1.

---

## 8. Construction progressive des 4 épreuves RNCP

### Bloc 1 — Cadrer
*Préparation de l'oral de 30 min*

- Cartographie parties prenantes
- Analyse demande/objectifs/enjeux
- SWOT opportunités/menaces
- Audit et diagnostic existant
- Risques + référentiel + indicateurs
- Veille et sources
- Comparatif solutions
- Ressources techniques
- Fonctionnalités/cahier des charges
- Charge et coûts
- Budget
- Architecture
- Axes de solution et argumentaire client

### Bloc 2 — Concevoir et développer
*Préparation du code + dossier de 30 pages max*

- Protocole de déploiement continu
- Critères qualité/performance
- Protocole d'intégration continue
- Architecture maintenable
- Prototype
- Frameworks/paradigmes
- Tests unitaires
- Mesures de sécurité
- Accessibilité
- Historique versions
- Version fonctionnelle/fiable/viable
- Cahier de recette
- Plan de correction des bogues
- Manuel de déploiement
- Manuel utilisateur
- Manuel de mise à jour

### Bloc 3 — Coordonner et piloter
*Préparation de l'oral de 45 min*

- Méthodologie
- Planning détaillé
- Ressources
- Outil de suivi
- Cas d'arbitrage
- Affectation des missions
- Styles managériaux
- Outils de communication
- Évaluation des compétences
- Plan de développement des compétences
- Comptes rendus d'évolution
- Points de validation
- Indicateurs de satisfaction
- Démonstration du logiciel

### Bloc 4 — MCO
*Préparation du dossier de 20 pages max*

- Processus de mise à jour des dépendances
- Système de supervision
- Processus de collecte/consignation des anomalies
- Fiche d'anomalie réelle
- Traitement d'une anomalie
- Recommandations d'amélioration
- Exemplaire du journal de version
- Problème résolu avec le support client

---

## 9. Jalons d'évaluation du fil rouge

| Jalon | Nom | Blocs | Critère de sortie |
|-------|-----|-------|-------------------|
| J0 | Cadrage validé | B1 | Go/No-Go : périmètre, faisabilité, risques, architecture, charge et budget. |
| J1 | Contrats API | B1/B2 | OpenAPI, sécurité, modèle de données, architecture logique. |
| J2 | Prototype intégré | B2 | Parcours critique Front/Back, tests, accessibilité, sécurité. |
| J3 | Docker Ready | B2/B4 | Reproductibilité locale, persistance, configuration et documentation. |
| J4 | Cloud Ready | B1/B2/B4 | Déploiement, pipeline, observabilité, coûts et performance. |
| J5 | Incident Day | B3/B4 | Incident injecté, consignation, arbitrage, hotfix, rollback/release. |
| J6 | Release Candidate | B2/B3/B4 | Recette, bugs, documentation, démonstration commanditaire. |
| J7 | RNCP Ready | B1-B4 | Dossier de preuves individuel et entraînement aux formats d'épreuve. |

### 9.1 Définition of Done commune

- Fonctionnalité démontrable sur l'environnement prévu.
- Code relu et fusionné selon le workflow.
- Tests associés exécutés avec résultat archivé.
- Documentation mise à jour.
- Aucune donnée sensible ou secret dans le dépôt.
- Accessibilité et sécurité considérées explicitement.
- Ticket ou user story relié au commit/PR.
- Preuve individuelle archivée dans le portfolio RNCP.

---

## 10. Grille globale de revue de jalon /20

| Axe | Pts | Indicateurs |
|-----|-----|-------------|
| Compréhension du besoin et cohérence métier | 3 | Fonctionnalités utiles, critères d'acceptation, priorisation. |
| Architecture et qualité technique | 4 | Découpage, maintenabilité, contrats, dette maîtrisée. |
| Développement, tests, sécurité, accessibilité | 5 | Produit fonctionnel, tests pertinents, sécurité et accessibilité démontrées. |
| Industrialisation et exploitation | 3 | Environnements, livraison, observabilité, gestion des incidents. |
| Pilotage et traçabilité | 3 | Planning, décisions, risques, arbitrages, documentation. |
| Démonstration et maîtrise individuelle | 2 | Capacité à expliquer, diagnostiquer et justifier sans réciter. |

> Cette grille de jalon ne remplace pas les grilles /20 de chaque cours ni les grilles officielles du RNCP. Elle sert à vérifier la santé globale du projet.

### 10.1 Règles anti-effet « passager clandestin »

- Chaque étudiant possède au minimum une fonctionnalité ou responsabilité technique identifiable par jalon.
- Le jury pédagogique peut demander une modification ou un diagnostic en direct.
- Un étudiant ne peut pas utiliser uniquement une production réalisée par un autre membre comme preuve personnelle.
- Les contributions sont vérifiées par Git, tickets, revues et journal de décisions.
- Les preuves RNCP sont sélectionnées individuellement, même si le produit a été construit en équipe.

---

## 11. Guide opérationnel pour les enseignants

Le fil rouge doit être visible dans chaque matière. La consigne n'est pas « faites un exercice Docker » ou « créez une API » isolément, mais « appliquez la notion du jour à NOVA et faites évoluer le produit commun ».

| Moment | Action enseignant | Action étudiant |
|--------|-------------------|-----------------|
| Début du cours | Rappeler le jalon NOVA et les acquis déjà disponibles. | Reprendre le dépôt et identifier l'impact du cours. |
| Pendant | Illustrer la notion puis fournir un mini-cas ou une contrainte NOVA. | Tester la notion sur une branche ou environnement de travail. |
| Fin de séquence | Déclencher la mission NOVA avec livrables et critères. | Intégrer, documenter, tester et déposer les preuves. |
| Évaluation | Évaluer uniquement le périmètre de la matière + maîtrise individuelle. | Démontrer le résultat et justifier les choix. |
| Passage au cours suivant | Transmettre les dépendances, décisions et dette éventuelle. | Conserver les artefacts réutilisables. |

### 11.1 Fiche de passage entre enseignants

- Version du produit et tag Git.
- Fonctionnalités terminées / non terminées.
- Architecture et ADR en vigueur.
- Dette technique connue.
- Risques ouverts.
- Anomalies bloquantes.
- Livrables déjà évalués.
- Compétences RNCP pour lesquelles des preuves existent déjà.
- Événement ou inject à déclencher dans la matière suivante.

---

## 12. Matrice cours ↔ compétences RNCP

| Cours / dispositif | Compétences travaillées ou alimentées |
|--------------------|----------------------------------------|
| Coordination Front & Back | C1.5, C2.1.2, C2.2.1, C2.2.2, C2.2.3, C2.3.1, C2.4.1, C3.1, C3.2.1, C3.2.2 |
| Web services | C1.3.2, C1.5, C2.2.1, C2.2.2, C2.2.3, C2.3.1, C2.3.2, C2.4.1 |
| Dév avec Docker | C2.1.1, C2.1.2, C2.2.3, C2.2.4, C2.4.1, C4.1.1 |
| Développer pour le cloud | C1.2.2, C1.3.2, C1.4.2, C1.5, C2.1.1, C2.1.2, C2.2.4, C4.1.2, C4.2.1, C4.2.2, C4.3.1, C4.3.2 |
| Transversal fil rouge | C1.1.1, C1.1.2, C1.2.1, C1.2.3, C1.3.1, C1.4.1, C1.6, C3.3.1, C3.3.2, C3.4.1, C3.4.2, C4.3.3 |

> Cette matrice est une matrice pédagogique de contribution. Elle ne constitue pas une décision d'acquisition RNCP : seule l'évaluation certificative selon le règlement et les grilles officielles peut valider une compétence.

---

## 13. Modèles d'artefacts à imposer

### 13.1 ADR — Architecture Decision Record
**Champs minimaux :** Contexte | Décision | Options comparées | Critères | Conséquences | Risques | Auteur/date

### 13.2 Fiche anomalie
**Champs minimaux :** ID | Version | Environnement | Symptôme | Étapes reproduction | Criticité | Cause | Correctif | Test non-régression | Release

### 13.3 Registre de risques
**Champs minimaux :** Risque | Probabilité | Impact | Criticité | Prévention | Plan de réponse | Indicateur | Responsable

### 13.4 Journal d'arbitrage
**Champs minimaux :** Situation | Options | Données disponibles | Décision | Impact coût/délai/qualité | Validation

### 13.5 Preuve individuelle RNCP
**Champs minimaux :** Compétence | Contexte | Action personnelle | Artefact/lien | Résultat | Ce que je justifie à l'oral

### 13.6 Structure minimale du dépôt

```
/apps/frontend
/apps/backend
/docs/architecture
/docs/api
/docs/rncp
/docs/runbooks
/infra
/tests
docker-compose.yml
CHANGELOG.md
README.md
```

---

## 14. Checklist finale responsable de filière

- [ ] Les quatre matières M2 Full Stack du ZIP ont une mission NOVA identifiable.
- [ ] Chaque matière possède une grille /20 et une frontière d'évaluation.
- [ ] Les 34 compétences du référentiel sont reliées à au moins une preuve ou activité du fil rouge.
- [ ] Les compétences éliminatoires sont explicitement repérées et font l'objet d'une preuve forte.
- [ ] Le produit permet de préparer les livrables attendus des Blocs 1, 2, 3 et 4.
- [ ] Le dossier de preuves reste individuel malgré le travail en équipe.
- [ ] Les étudiants disposent d'une version fonctionnelle, fiable et viable pour le Bloc 2 et la démonstration du Bloc 3.
- [ ] Le projet produit de vraies traces MCO : supervision, anomalie, correctif, journal de versions et support.
- [ ] Les exigences de sécurité, accessibilité et impact environnemental ne sont pas traitées comme des annexes.
- [ ] Les enseignants savent précisément ce qu'ils évaluent et ce qu'ils n'évaluent pas.

---

## Conclusion

NOVA fournit un fil conducteur unique pour le M2 Full Stack : le produit évolue avec les cours, les enseignants disposent de missions évaluables sans sortir de leur syllabus, et les étudiants accumulent progressivement des preuves cohérentes avec le RNCP39583. L'objectif n'est pas de « faire le RNCP à la place du RNCP », mais de faire en sorte qu'à la fin de l'année les compétences attendues aient été exercées dans un contexte suffisamment réaliste pour pouvoir être démontrées individuellement.