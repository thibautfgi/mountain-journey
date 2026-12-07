# Épreuve de certification — notes au propre

*Nov 19, 2026 · @Inarinokaze*

---

## Vue d'ensemble de la certification

**Titre visé :** Expert en développement logiciel, RNCP 39583, niveau 7 (certificateur YNOV).

Il faut valider les 4 blocs, chacun évalué séparément et individuellement.

Le jury de certification se réunit en octobre 2027.

## Règles de validation

- Un bloc est validé si au moins 50 % de ses compétences sont « acquises » et si aucune compétence éliminatoire n'est « non acquise ».
- Un bloc non validé se repasse en entier, pas seulement la compétence ratée.
- Rattrapage possible seulement si moins de 50 % des blocs sont invalidés.
- Livrables et supports de présentation à déposer sur DigiformaCertif (ynov.mycertif.app) dans les délais, sinon le bloc est invalidé.
- Transmettre au campus le diplôme prérequis dès la rentrée, sinon pas de passage devant le jury.
- Documents de référence à s'approprier : référentiel du titre, règlement général, règlement spécial (détail des livrables, sur la Toolbox apprenant) et grille d'évaluation de chaque bloc.

## Calendrier des blocs (2027)

| Bloc | Intitulé | Dates | Épreuve | Format |
|------|----------|-------|---------|--------|
| 1 | Cadrer un projet de développement d'applications logicielles | 12 au 16 juillet (S28) | Oral | 45 min : 30 min de présentation + 15 min d'échange avec le jury |
| 2 | Concevoir et développer des applications logicielles | 19 au 23 juillet (S29) | Écrit | Code source + dossier de 30 pages max (hors annexes) |
| 4 | Maintenir l'application en condition opérationnelle | 16 au 20 août (S33) | Écrit | Dossier de 20 pages max (hors annexes et pages de garde) |
| 3 | Coordonner et piloter un projet de développement | 6 au 27 septembre (S36 à S39) | Oral | 45 min : 30 min de présentation + 15 min d'échange |

---

## Bloc 1 (oral) : compétences et conseils

Le Bloc 1 compte 11 compétences dont 5 éliminatoires : **C1.1.1, C1.2.2, C1.3.2, C1.4.1 et C1.6**.

Le cours du 19/11 a couvert les 11 compétences.

### Format des slides

- Slide 1 : nom du projet.
- Slide 2 : qui on est.
- Ensuite une slide par compétence (plusieurs si besoin) : en haut, l'intitulé de la compétence avec son numéro en rouge ; en bas, en vert, la preuve que la compétence est acquise.
- On peut remettre le texte du référentiel sur la slide.

### Tableau des compétences du Bloc 1

| Compétence | En bref | Livrable attendu (grille) | Éliminatoire |
|------------|---------|---------------------------|--------------|
| C1.1.1 | Cartographier les acteurs et leur niveau d'implication | Cartographie des parties prenantes | **Oui** |
| C1.1.2 | Analyser la demande du commanditaire | Analyse de la demande, objectifs et enjeux par partie prenante | Non |
| C1.2.1 | Cartographier opportunités et menaces | Cartographie opportunités / menaces (ex. SWOT) | Non |
| C1.2.2 | Évaluer la faisabilité technique | Démarche d'audit + diagnostic des infrastructures existantes | **Oui** |
| C1.2.3 | Cartographier les risques techniques et fonctionnels | Cartographie des risques, référentiel de suivi, indicateurs de contrôle | Non |
| C1.3.1 | Réaliser une veille technique, technologique et réglementaire | Méthodologie, sources et outils de veille | Non |
| C1.3.2 | Sélectionner l'architecture technique | Étude comparative des solutions + ressources nécessaires | **Oui** |
| C1.4.1 | Évaluer la charge de travail | Diagramme de fonctionnalités ou cahier des charges + charge en jours-homme | **Oui** |
| C1.4.2 | Estimer le coût | Estimation des coûts + budget prévisionnel | Non |
| C1.5 | Modéliser l'architecture logicielle | Schémas d'architecture légendés | Non |
| C1.6 | Préconiser et argumenter auprès du client | Préconisations + argumentaire | **Oui** |

### C1.1.1 Cartographie des parties prenantes (éliminatoire)

- Montrer qu'on a analysé le problème et les besoins de chaque partie prenante, comme un audit, pour pouvoir ensuite le résoudre et le gérer.
- Un diagramme UML des acteurs ne suffit pas : il manque le niveau d'implication. Ajouter un tableau acteur / rôle / explication.
- Lister tous les acteurs du projet, sans exception, y compris externes (ex. fournisseurs). Pour que ce total reste raisonnable (pas 30), on dimensionne le périmètre du projet : on ne trie pas les acteurs.
- Possible de filmer la réalisation du diagramme pour prouver comment on l'a fait. À l'écrit, la méthode aurait pu aller en annexe.

### C1.1.2 Analyse de la demande

- Présenter l'analyse (problèmes, besoins) pour toutes les parties prenantes, par exemple avec un diagramme UML des besoins.
- Faire ressortir une seule problématique, pas 10 : il peut y en avoir d'autres, mais une est mise en avant et sert de fil rouge au bloc. On peut rappeler qu'on n'en traite qu'une.

### C1.2.1 Opportunités et menaces (SWOT)

- Faire le SWOT soi-même, pas par IA : un SWOT généré est générique, identique pour tout le monde et sans explication.
- Y mettre l'analyse RSE (impact environnemental) et l'impact des interactions avec d'autres projets.

### C1.2.2 Faisabilité technique et audit (éliminatoire)

- Prévoir plusieurs slides. Montrer la démarche d'audit et comment elle a été menée, par exemple sur un Gantt : jour 1 rencontre avec les métiers, puis la cybersécurité, etc.
- Diagnostic de l'existant : langages (avec leurs logos, expliqués), bases de données, architecture et technologies.
- Justifier les choix, ex. un langage déjà maîtrisé par l'équipe coûte moins cher (pas de formation).
- Pas d'audit possible dans le projet réel ? L'inventer et dimensionner le projet, ou prendre un autre projet plus consistant. Seul, on peut s'inventer un contexte d'entreprise.
- Adopter une posture d'expert : « En tant qu'expert, je pense que… », « j'ai corrigé… ».
- Avoir un avis critique sur la faisabilité et citer les problèmes possibles, plutôt que « je suis sûr que ».
- L'audit doit répondre au ROI : le projet peut-il être mené jusqu'au bout ? Les équipes sont-elles formées ?

### C1.2.3 Maîtrise des risques

- Cartographier les risques avec l'explication, la méthode de calcul et la criticité.
- Notions à mobiliser : RTO (Recovery Time Objective), RPO (Recovery Point Objective), MCO, BIA (Business Impact Analysis), RACI.
- Si le coût pèse fortement sur les choix, c'est une justification recevable : faire le maximum possible pour la sécurité des données et le choix des technos, et prévoir une V2 (plus de sécurité, meilleures perfs) si des fonds arrivent plus tard.

### C1.3.1 Veille technologique

- 2 à 3 slides : synthèse des sources, benchmark, captures des sites de veille.
- Prouver la veille : newsletters reçues dans sa boîte mail, ouvrir le canal en direct, tickets de veille sur Trello ou Jira, moments de veille placés sur le Gantt.
- Montrer l'impact sur le projet, ex. le client veut du PHP et une faille vient d'être découverte grâce à la veille.
- Inclure l'impact environnemental, ex. le fournisseur suit-il des normes de réutilisation des serveurs ?
- L'IA peut aider à chercher, mais la veille reste une démarche personnelle et l'IA n'est pas un argument.

### C1.3.2 Choix de l'architecture technique (éliminatoire)

- Pousser l'étude comparative loin : pour un SaaS, pourquoi AWS plutôt qu'Azure ou OVH ? Pour un LLM, quel matériel derrière, quels GPU ?
- Le budget est un vrai enjeu, mais ne doit pas être le seul argument de décision. S'il pèse, garder la cohérence avec les schémas qui suivent.
- Attention aux incohérences que l'IA peut introduire.
- Y mettre tout ce qui touche à l'impact environnemental : super important pour cette compétence éliminatoire.

### C1.4.1 Charge de travail (éliminatoire)

- Compétence souvent éliminatoire sur les rôles d'expert.
- Exprimer la charge en jours-homme : un jour travaillé = 7 h (le travail peut se faire la nuit, par tranches de 7 h).
- Outil d'analyse fonctionnelle : par exemple un diagramme de fonctionnalités (UML) avec une légende explicative. Ça tient bien sur une slide.
- Montrer que l'expérience utilisateur est prise en compte dans les fonctionnalités : UX/UI, personas.

### C1.4.2 Estimation des coûts

- Partir du budget et de la charge de travail estimée en C1.4.1.
- Un schéma ou une grande matrice : 1. l'estimation, 2. sa justification.
- C'est présenté au client, donc vulgariser : la façon de parler au client est notée par le jury.

### C1.5 Architecture logicielle

- À démontrer sur 2 ou 3 slides, à partir du scénario.
- Le métier est central : l'organisation et l'humain sont la plus-value face à l'IA. Ex. le comptable veut un outil de comptabilité : l'architecture doit montrer qu'on comprend son métier.
- Possible de mettre l'architecture en forme dans un GIF.

### C1.6 Préconisations au client (éliminatoire)

- Parler au jury comme à des clients et vulgariser.
- Prendre en compte et traiter les objections ; adapter les supports de communication.
- Les objections arrivent dans les dernières slides : leur évaluation peut déborder sur les questions du jury. Savoir se remettre en question et répondre aux besoins des métiers et des clients.

### Points de vigilance sur tout le bloc

- Garder la cohérence entre toutes les compétences : mêmes choix, mêmes chiffres de la charge au coût et à l'architecture.
- Dès qu'on touche à la RSE, à l'impact environnemental ou à l'accessibilité (handicap, ex. daltonisme), il faut le mentionner et le présenter.

---

## Bloc 2 (écrit) : compétences et conseils

Le Bloc 2 compte 9 compétences dont 4 éliminatoires : **C2.2.1, C2.2.2, C2.2.3 et C2.3.1**.

C2.1.2 n'a pas fait l'objet de conseils spécifiques.

### Principes de l'écrit

- Pas d'oral pour se défendre : chaque compétence doit être prouvée, preuve à l'appui, dans le rapport. Bien se servir des annexes pour ajouter des explications.
- Recommandé (pas obligatoire) : un seul projet global pour les 4 blocs, pour la cohérence. Le Bloc 2 met en place ce que l'audit du Bloc 1 a fait ressortir.
- La première colonne du tableau du référentiel PDF (le référentiel d'activités) devient vitale pour l'écrit.

### Tableau des compétences du Bloc 2

| Compétence | En bref | Livrable attendu (grille) | Éliminatoire |
|------------|---------|---------------------------|--------------|
| C2.1.1 | Mettre en œuvre les environnements de déploiement et de test | Protocole de déploiement continu + critères de qualité et de performance | Non |
| C2.1.2 | Configurer l'intégration continue | Protocole d'intégration continue | Non |
| C2.2.1 | Concevoir un prototype | Architecture maintenable, présentation d'un prototype, frameworks et paradigmes | **Oui** |
| C2.2.2 | Développer un harnais de tests unitaires | Jeu de tests unitaires couvrant une fonctionnalité | **Oui** |
| C2.2.3 | Développer un code sécurisé et accessible | Mesures de sécurité (OWASP Top 10) + actions d'accessibilité (RGAA, Opquast…) | **Oui** |
| C2.2.4 | Déployer progressivement | Historique des versions + dernière version fonctionnelle | Non |
| C2.3.1 | Élaborer le cahier de recettes | Cahier de recettes | **Oui** |
| C2.3.2 | Planifier la correction des bogues | Plan de correction des bogues | Non |
| C2.4.1 | Rédiger la documentation technique | Manuels de déploiement, d'utilisation et de mise à jour | Non |

### Première page

Contexte global du projet.

### C2.1.1 Environnements de développement et de test

- Rappeler un mini-contexte lié à la compétence, dans le cadre posé en première page.
- Expliquer comment on est arrivé au protocole de déploiement continu et aux critères de qualité et de performance.
- Preuves dans le rapport : le protocole de CD, les critères de performance et leurs critères de validation.
- Montrer la chaîne du workflow jusqu'au CI/CD : raisonne-t-on par sprint ? À quel moment se font la sécurisation et les tests ? Captures de draw.io, Jira, Trello ou Notion.
- Sous la capture, expliquer le protocole. Ex. : « sur 15 jours, je commence par…, puis…, et je termine par les tests » (ex. JUnit).
- Critères de qualité et de performance : inspecteur du navigateur ou outils dédiés, avec captures en preuve.
- Le « comment » va en annexe, sous forme de tuto (ex. comment j'ai activé l'outil). Dans le rapport, y renvoyer : « cf. annexe X p. X ».

### C2.2.1 Prototype (éliminatoire)

- Bien respecter les livrables demandés : une architecture structurée et maintenable, la présentation d'un des prototypes, l'usage de frameworks et de paradigmes de développement.
- C'est un prototype, pas l'app finale : un POC fonctionnel, plus ou moins abouti visuellement. Il faut du code source et des bibliothèques en place, pas un simple wireframe interactif.
- Le code n'est pas la preuve : la preuve, c'est la réflexion. Captures du paradigme, des composants de l'interface et de l'outil, avec légende et flèches.
- Le « comment » va en annexe : quelques extraits de code montrant l'implémentation d'une fonctionnalité, pas tout le code.
- Architecture : la montrer par exemple avec un diagramme de classes. Maintenabilité : la montrer avec la CI/CD et le versioning.
- Sécurité : règles de mot de passe (une majuscule, un chiffre), protection contre l'injection SQL (capture à l'appui), double authentification…

### C2.2.2 Tests unitaires (éliminatoire)

- Utiliser le framework de tests qu'on maîtrise le mieux.
- Le jeu de tests couvre une fonctionnalité demandée et la majorité du code développé.
- Preuve : capture du rapport de tests. S'il fait 10 pages, mettre la première dans le rapport et le reste en annexe.

### C2.2.3 Sécurité et accessibilité (éliminatoire)

- À partir d'ici, le code source entre dans les preuves.
- Sécurité : anonymisation des données transférées, hachage (SHA), sécurisation des données et de leurs transferts, …
- Accessibilité (malvoyants, daltoniens…) : montrer ce qui a été mis en place, par exemple un plugin, avec le code à l'appui.
- Faire très attention à l'accessibilité, souvent oubliée.

### C2.2.4 Déploiement progressif

- Montrer le versioning et l'historique des différentes versions.

### C2.3.1 Cahier de recettes (éliminatoire)

- Pas de simples tests unitaires : rédiger des scénarios.
- Couvrir la totalité des recettes prévues : toutes les fonctionnalités attendues, avec des tests fonctionnels, structurels et de sécurité conformes au plan défini.

### C2.3.2 Plan de correction des bogues

- Le plan peut être associé à un Gantt.
- Prouver la correction sur le fonctionnement global du logiciel, pas par des tests unitaires ou d'intégration.
- Prévoir un glossaire des bogues classiques : « s'il se passe ça, j'ai prévu ça pour le résoudre ».

### C2.4.1 Documentation technique

- Manuels de déploiement, d'utilisation et de mise à jour. Un README peut servir, mais associé à ces trois manuels.
- C'est la dernière compétence du dossier : y mettre les manuels complets s'il reste de la place (sinon une partie en annexe).

---

## Bloc 3 (oral) : compétences et conseils

Le Bloc 3 compte 7 compétences dont 3 éliminatoires : **C3.1, C3.2.1 et C3.4.2**. L'oral a lieu après les écrits des Blocs 2 et 4 : c'est une vraie démonstration de ce qu'on a fait.

Mettre l'intitulé complet de la compétence dans le titre de chaque slide.

### Tableau des compétences du Bloc 3

| Compétence | En bref | Livrable attendu (grille) | Éliminatoire |
|------------|---------|---------------------------|--------------|
| C3.1 | Planifier l'exécution du projet | Méthodologie choisie, planning détaillé, ressources nécessaires | **Oui** |
| C3.2.1 | Piloter l'avancement | Outil de suivi de projet | **Oui** |
| C3.2.2 | Arbitrer à partir des écarts constatés | Un cas d'arbitrage rencontré | Non |
| C3.3.1 | Piloter l'équipe | Affectation des missions, styles managériaux, outils de communication | Non |
| C3.3.2 | Évaluer les besoins en compétences | Grille d'évaluation des compétences + plan de développement des compétences | Non |
| C3.4.1 | Rendre compte au client | Comptes rendus, points de validation, indicateurs de satisfaction | Non |
| C3.4.2 | Démontrer le logiciel | Démonstration des fonctionnalités devant le jury | **Oui** |

### C3.1 Planification (éliminatoire)

- Présenter le planning détaillé et la méthodologie choisie.
- Une seule méthode, cohérente avec le projet : Scrum, cycle en V ou Kanban. Pas de « Scrum-Kanban », même si les principes se ressemblent.
- Scrum + un tableau. Kanban : basique, 3 colonnes ; au-delà, ce n'est plus du Kanban.
- Preuves : captures de Trello, Jira, du Gantt… Faire vivre un ticket de bout en bout.

### C3.2.1 Pilotage de l'avancement (éliminatoire)

- Montrer qu'on se sert vraiment de l'outil de suivi : pilotage, avancement, indicateurs.

### C3.2.2 Arbitrage

- Présenter un cas d'arbitrage rencontré pendant le projet : « en tant que Scrum Master, j'ai eu l'occasion de… ».
- Ex. : redécouper un ticket en deux, ou recruter quelqu'un parce que la technicité demandée était trop élevée.

### C3.3.1 Pilotage de l'équipe

- Prendre le rôle de Scrum Master : c'est celui qui couvre le plus de compétences du RNCP.
- Rester cohérent avec les parties prenantes du Bloc 1.
- Affectation des missions : présenter 2 ou 3 tickets réalisés et leur attribution.
- Style managérial (directif, persuasif, participatif, délégatif) : l'expliquer depuis son rôle de Scrum Master ou de Product Owner.
- Outils de communication avec l'équipe et leurs objectifs : non détaillé en cours.

### C3.3.2 Besoins en compétences

- En tant qu'expert, montrer comment on jauge et juge les compétences de l'équipe, et comment on gère l'équipe en conséquence (ex. recrutement d'un freelance).
- Ex. de conclusion : après évaluation des compétences, besoin de 4 jours de formation.

### C3.4.1 Comptes rendus au client

- Rédiger un compte rendu vulgarisé.
- Présenter la planification des points de validation réalisés et les indicateurs de satisfaction.
- Possible de simuler des échanges par mail avec un client et une enquête de satisfaction.
- À confirmer : sur un projet mené seul de bout en bout, il n'y aurait pas de réunion (noté « pas sûre »).

### C3.4.2 Démonstration (éliminatoire)

- Démonstration du logiciel par le candidat : déroulé du code et des fonctionnalités.
- Elle a lieu dans les 5 dernières minutes : c'est le moment de réveiller le jury, qui doit valider le projet.
- Support : une vidéo du projet avec annotations ou sous-titres.

### Fin de l'oral

- Sur la dernière slide, demander : « Avez-vous des questions à me poser, même sur les blocs écrits ? »
- Si le jury n'a pas de question sur le Bloc 3, soulever soi-même la question des blocs écrits : c'est l'occasion de lever d'éventuels points bloquants.

---

## Bloc 4 (écrit) : compétences et conseils

Le Bloc 4 compte 7 compétences dont 3 éliminatoires : **C4.1.2, C4.2.1 et C4.3.2**. Sur le taux global, c'est souvent le bloc qui n'est pas validé.

### Tableau des compétences du Bloc 4

| Compétence | En bref | Livrable attendu (grille) | Éliminatoire |
|------------|---------|---------------------------|--------------|
| C4.1.1 | Gérer les mises à jour des dépendances | Description du processus de mise à jour des dépendances | Non |
| C4.1.2 | Concevoir la supervision et les alertes | Description du système de supervision | **Oui** |
| C4.2.1 | Consigner les anomalies | Processus de collecte et de consignation + fiche d'une anomalie rencontrée | **Oui** |
| C4.2.2 | Créer et déployer un correctif | Traitement d'une anomalie détectée pendant le projet | Non |
| C4.3.1 | Proposer des axes d'amélioration | Recommandations argumentées | Non |
| C4.3.2 | Tenir un journal des versions | Un exemplaire du journal de version | **Oui** |
| C4.3.3 | Collaborer avec le support | Un problème résolu avec le support client | Non |

### C4.1.1 Mise à jour des dépendances

- Quand l'app tourne bien, on a tendance à négliger la veille sur ses dépendances : c'est justement à ce moment-là qu'il faut la maintenir.
- Décrire le processus : planning, fréquence des mises à jour, conditions, dépendances et périmètre des logiciels concernés.
- Mise à jour automatique : prévoir la reprise d'activité et le rollback si ça plante.
- Mise à jour manuelle : on peut tester sur un réseau secondaire et faire des rollbacks plus facilement.

### C4.1.2 Supervision et alertes (éliminatoire)

- C'est l'un des points d'échec fréquents du Bloc 4. Approche DevSecOps.
- Décrire les sondes mises en place côté infra (ex. Suricata, Sysmon) et plusieurs vecteurs de KPI.
- La difficulté n'est pas d'installer les sondes : les outils de supervision peuvent consommer tellement de ressources que la remontée des logs devient le problème. Le montrer par des captures ; si on y affiche des adresses IP ou des URL, les garder cohérentes d'une capture à l'autre.
- Outils de supervision possibles : Elasticsearch, Kibana, Wazuh, Splunk (payant), Grafana.
- Les KPI remontés surveillent la disponibilité de l'app : tests d'API, serveur SQL actif, processeur surchargé. Pour chacun, une image et une explication de pourquoi ce KPI.
- Une alerte par mail peut suffire, à condition de la justifier. Il faut définir les seuils d'alerte.
- Il n'est demandé nulle part de mettre l'app en ligne.

**De l'événement à l'incident :**

1. Toute action sur le réseau est un événement et génère un log.
2. La corrélation de plusieurs événements déclenche une alerte.
3. Un incident survient si l'alerte reste sans réponse, ou si les événements n'ont déclenché aucune alerte.

Exemple en cybersécurité : une tentative de connexion, depuis une adresse située en Russie, répétée automatiquement. Ces 3 événements corrélés déclenchent une alerte, puis le blocage de l'adresse IP.

### C4.2.1 et C4.2.2 Anomalies (C4.2.1 éliminatoire)

Une anomalie est un problème qui n'a pas encore reçu de criticité.

- C4.2.1 : décrire le processus de collecte et de consignation des anomalies, et présenter la fiche d'une anomalie rencontrée pendant le projet.
- C4.2.2 : montrer les étapes du traitement : je vois le bug, voici sa source, voici comment je le résous, voici le résultat.

### C4.3.1 Axes d'amélioration

- Expliquer et argumenter les recommandations.
- Attention à la cohérence avec le reste du dossier.

### C4.3.2 Journal des versions (éliminatoire)

- Présenter un exemplaire du journal de version : changelog ou journal de release.

### C4.3.3 Collaboration avec le support

- Générer un ticket support et montrer le cheminement de la discussion avec un client.
- Présenter les acteurs (service client, SAV) et l'outil utilisé : gestion de tickets, résolution par mail…

---

## Conseils généraux (tous blocs)

### Un projet individualisé

- Les livrables sont strictement individuels. Même sur un projet de groupe, ne pas fournir la même preuve que les autres membres : tout doit porter son prénom.
- Tout plagiat est considéré comme une fraude, même involontaire : sur un travail de groupe, rendre la même preuve qu'un autre membre compte comme plagiat, même sans intention de copier.
- Présenter le projet comme une reconstitution professionnelle plutôt que comme un projet professionnel fictif.
- Ne pas surdimensionner. Le projet fil rouge actuel l'est et devra être redimensionné.

### Utilisation de l'IA

- Pas de code généré par IA. Si l'IA est utilisée, l'annoter clairement (balises IA) et y faire très attention ; l'IA peut d'ailleurs servir à vérifier ces balises.
- Les preuves se font à la main (draw.io, etc.), dans cet ordre : architecture, infra, flux de données, tableau RACI, logique métier, puis le code. L'IA peut aider, mais pas produire les preuves.
- Sur les captures d'écran, laisser l'URL visible (ex. celle de draw.io) pour prouver que le schéma a été fait à la main.

### Preuves et livrables

- Pas besoin de fournir l'application complète : seulement les preuves qui valident les compétences ; le code sert de preuve. Partie pas encore détaillée en cours.
- Faire des vidéos pour les démonstrations.

### Jour de l'oral

- Tester la connexion de sa machine au projecteur.
- Prévoir une clé USB pour le jury au cas où ça ne fonctionne pas.
- À l'oral du Bloc 3 (septembre), les autres blocs sont déjà rendus : on peut y faire référence.
- À l'oral : avoir un maximum de repères pour tenir son discours. Les notes explicatives sont permises, pas montrées au jury, mais à ne pas lire. On peut s'éloigner de l'ordinateur pendant les vidéos pour montrer qu'on se passe de ses notes.

---

## Checklist de préparation

- [ ] Transmettre au campus le diplôme prérequis
- [ ] Lire le règlement spécial de certification (Toolbox apprenant) pour le détail des livrables
- [ ] Redimensionner le projet fil rouge et choisir la problématique principale
- [ ] Fixer le contexte d'entreprise (réel ou reconstitué) et la démarche d'audit
- [ ] Lancer dès maintenant une veille traçable : newsletters, tickets Trello ou Jira, créneaux sur le Gantt
- [ ] Produire à la main les schémas (parties prenantes, SWOT, architecture, flux, RACI)
- [ ] Filmer la réalisation des preuves clés et les démos
- [ ] Vérifier chaque compétence de la grille point par point, en priorité les éliminatoires
- [ ] Vérifier la cohérence des choix et des chiffres d'une compétence à l'autre (charge, coût, architecture)
- [ ] Déposer livrables et supports sur DigiformaCertif avant chaque échéance