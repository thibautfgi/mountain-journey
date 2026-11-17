# Auth Service (mj-auth) - Instructions Détaillées

## 🔐 Vue d'ensemble

Le service d'authentification gère toute la sécurité et la gestion des utilisateurs dans Mountain Journey.

## 🎯 Responsabilités

- Authentification des utilisateurs (Login/Register)
- Gestion des sessions utilisateur
- Génération et validation des tokens JWT
- Stockage des données utilisateur
- Gestion des permissions et rôles
- Logout des utilisateurs

## 🛠️ Stack Technologique

- **Framework** : Spring Boot
- **Language** : Java
- **Build Tool** : Maven
- **Security** : Spring Security
- **Tokens** : JWT (JSON Web Tokens)
- **Database** : (À vérifier - MySQL/PostgreSQL/etc.)

## 📂 Structure du Projet

```
mj-auth/
├── src/main/java/
│   └── com/mountainjourney/
│       ├── controller/      # REST Endpoints
│       ├── service/         # Logique métier
│       ├── repository/      # Accès base de données
│       ├── model/           # Entités (User, Role, etc.)
│       ├── security/        # Configuration Spring Security
│       ├── jwt/             # Gestion JWT
│       └── config/          # Configurations
├── src/main/resources/
│   └── application.properties # Configuration app
├── pom.xml                  # Dépendances Maven
└── Dockerfile               # Docker config
```

## 🔌 Endpoints Principaux

### Authentication
- `POST /api/auth/register` : Enregistrement nouvel utilisateur
- `POST /api/auth/login` : Connexion utilisateur
- `POST /api/auth/logout` : Déconnexion
- `POST /api/auth/refresh` : Rafraîchir le token

### User Management
- `GET /api/users/{id}` : Récupérer détails utilisateur
- `PUT /api/users/{id}` : Modifier utilisateur
- `DELETE /api/users/{id}` : Supprimer utilisateur

## 🔐 JWT Token Structure

Les tokens JWT contiennent généralement :
- **Header** : Algorithme et type
- **Payload** : Données utilisateur (id, email, rôles)
- **Signature** : Validation du token

Exemple payload :
```json
{
  "sub": "user_id",
  "email": "user@example.com",
  "roles": ["ROLE_USER"],
  "iat": 1234567890,
  "exp": 1234571490
}
```

## 🚀 Commands

```bash
npm run auth:install  # Maven clean install
npm run auth:start    # Démarrage du service (port 8081)
npm run auth:test     # Tests unitaires
```

## ⚙️ Configuration

Le fichier `application.properties` contient :
- Port du service
- Configuration base de données
- Clés JWT (secret, expiration)
- Configuration CORS
- Configuration logging

Exemple :
```properties
server.port=8081
spring.datasource.url=jdbc:mysql://localhost:3306/mountain_journey
spring.datasource.username=root
spring.datasource.password=password
jwt.secret=your-secret-key
jwt.expiration=86400000
```

## 🔒 Spring Security

- Configure les routes sécurisées
- Vérifie les tokens JWT
- Gère les filtres d'authentification
- Protège les endpoints

## 👥 Modèles de Données

### User
```
- id (PK)
- email (unique)
- password (encrypted)
- firstName
- lastName
- createdAt
- updatedAt
- roles (relation)
```

### Role
```
- id (PK)
- name (ROLE_USER, ROLE_ADMIN, etc.)
```

## 🔄 Flux d'Authentification

1. Utilisateur envoie credentials à `/api/auth/login`
2. Service vérifie les identifiants
3. Service génère un JWT token
4. Frontend reçoit le token
5. Frontend inclut le token dans Authorization header pour les requêtes futures
6. Service valide le token à chaque requête

## 🐛 Points d'Attention

- Vérifier que la base de données est accessible
- Vérifier que le secret JWT est configuré correctement
- Vérifier que CORS est configuré pour accepter le frontend
- Vérifier que les tokens ne sont pas stockés en plain text
- Vérifier que les mots de passe sont hashés (bcrypt, argon2, etc.)
- Vérifier l'expiration des tokens
