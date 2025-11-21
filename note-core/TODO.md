# TODO - Note App (mise à jour 2025-11-18)

Cette checklist couvre tout le cycle de création et de livraison de l’application. Les cases cochées sont déjà implémentées dans ce repo.

## 0) Prérequis
- [ ] Docker Desktop installé
- [ ] (Optionnel) Java 21 + Maven si exécution hors Docker
- [ ] Éditeur (IntelliJ/JetBrains IU recommandé)

## 1) Bootstrap Spring Boot
- [x] Projet Spring Boot 3.x initialisé (Web, JPA, Security, PostgreSQL, Lombok, Test)
- [x] `pom.xml` avec JJWT et SpringDoc OpenAPI

## 2) Modèle de domaine (entities)
- [x] Level(id, name)
- [x] Semester(id, name, level)
- [x] Subject(id, ue, name, credit, semester)
- [x] Student(id, etu, lastname, firstname, birthday)
- [x] Subscription(id, semester, student)
- [x] Grade(id, subject, subscription, grade, session[YearMonth nullable])
- [x] User(id, username, password) avec `@Table(name = "users")`

## 3) Repositories (Spring Data JPA)
- [x] LevelRepository (existsByName)
- [x] SemesterRepository (existsByName)
- [x] SubjectRepository
- [x] StudentRepository (existsByEtu)
- [x] SubscriptionRepository: findBySemesterNameAndStudentEtu, findBySemesterLevelNameAndStudentEtu
- [x] GradeRepository: findBySubscriptionId
- [x] UserRepository: findByUsernameAndPassword

## 4) Services + implémentations
- [x] GradeService: getGradesBySemesterNameAndStudentEtu, getGradesByLevelNameAndStudentEtu
- [x] GradeServiceImpl: validations + mapping vers GradeDto
- [x] UserService: getUserByUsernameAndPassword
- [x] UserServiceImpl: lookup repo -> UnauthorisedException si KO; sinon AuthResponse avec JWT

## 5) DTOs et utilitaires
- [x] GradeDto(ue, subjectName, credit, grade, session, levelName, semesterName, studentEtu)
- [x] AuthRequestDto(username, password)
- [x] AuthResponse(username, token)
- [x] Response.success/error
- [x] Exceptions: EntityNotFoundException, UnauthorisedException
- [x] GlobalExceptionHandler -> 401/404/500

## 6) Contrôleurs
- [x] AuthController: POST /api/auth/login -> Response.success(AuthResponse)
- [x] GradeController:
  - [x] GET /api/grades/semesters?semesterName=S1&studentEtu=ETU001
  - [x] GET /api/grades/levels?levelName=L1&studentEtu=ETU001

## 7) Sécurité JWT
- [x] JwtService: génération + extraction username
- [x] JwtAuthenticationFilter: extrait Bearer token, peuple SecurityContext
- [x] SecurityConfig:
  - [x] Autorise /api/auth/**, /v3/api-docs/**, /swagger-ui/**
  - [x] Protège /api/grades/**
  - [x] Stateless, CSRF disabled

## 8) Swagger / OpenAPI
- [x] Dépendance: springdoc-openapi-starter-webmvc-ui
- [x] OpenApiConfig: security scheme Bearer JWT
- [x] Accès UI: /swagger-ui/index.html

## 9) Configuration `application.properties`
- [x] Datasource via env: DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD
- [x] JPA: spring.jpa.hibernate.ddl-auto (défaut: update, overridable via env)
- [x] Initialisation SQL:
  - [x] spring.sql.init.mode=always
  - [x] spring.jpa.defer-datasource-initialization=true (exécuter data.sql après le schéma)
- [x] JWT: app.jwt.secret, app.jwt.expiration-ms (overridable via env)

## 10) Données de départ (data.sql)
- [x] Levels: L1, L2, L3
- [x] Semesters: S1,S2 -> L1; S3,S4 -> L2
- [x] Subjects: toutes les UE S1 à S4 (selon le programme fourni)
- [x] Students: ETU001, ETU002
- [x] Subscriptions: ETU001(S1,S2), ETU002(S3,S4)
- [x] Grades: quelques notes d’exemple
- [x] User app: admin/password
- [x] Idempotence: `WHERE NOT EXISTS`

## 11) Dockerisation
- [x] Dockerfile multi-étapes (Maven build + JRE 21)
- [x] .dockerignore
- [x] docker-compose.yaml:
  - [x] Service postgres: image postgres:16, variables d’env (user/db/password), volume, healthcheck
  - [x] Service app: build Dockerfile, dépend du healthcheck, env DB/JWT
- [x] README avec commandes de run

## 12) Tests rapides (dev productivity)
- [x] JetBrains `tests.http`: login, grades/semesters, grades/levels (capture token auto)
- [x] Collection Postman avec variables (host, semester, level, etu, token)

## 13) Qualité: build, smoke tests
- [ ] Pipeline CI (GitHub Actions) pour `mvn -B -DskipTests package`
- [ ] Tests unitaires de services (mock repositories)
- [ ] Tests d’intégration API (WebMvcTest/TestRestTemplate)

## 14) Durcissement (pour la prod)
- [ ] Hachage des mots de passe (BCrypt) au lieu du clair
- [ ] Expiration courte + refresh token
- [ ] Variables/secret manager pour JWT et DB (ne pas commiter de secrets)
- [ ] Rôles/autorités (ROLE_USER / ROLE_ADMIN) si besoin
- [ ] Flyway (ou Liquibase) pour versionner DDL + données

## 15) Observabilité (optionnel)
- [ ] Actuator (health, info) exposé derrière contrôle d’accès
- [ ] Logs structurés et corrélation des requêtes

---

## Commandes utiles

### Lancer en Docker
```cmd
docker compose build
docker compose up -d
docker compose logs -f app
```

### Accéder à Swagger
- UI: http://localhost:8080/swagger-ui/index.html
- OpenAPI JSON: http://localhost:8080/v3/api-docs

### Authentification (récupérer un token)
```cmd
curl -X POST http://localhost:8080/api/auth/login -H "Content-Type: application/json" -d "{\"username\":\"admin\",\"password\":\"password\"}"
```

### Appeler un endpoint protégé (exemples)
```cmd
curl "http://localhost:8080/api/grades/semesters?semesterName=S1&studentEtu=ETU001" -H "Authorization: Bearer VOTRE_TOKEN"

curl "http://localhost:8080/api/grades/levels?levelName=L1&studentEtu=ETU001" -H "Authorization: Bearer VOTRE_TOKEN"
```

### Re-créer la base (si besoin de réinitialiser l’utilisateur Postgres et les données)
```cmd
docker compose down -v
docker compose up -d
```

Notes:
- L’utilisateur Postgres (`POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`) est créé par l’image `postgres` au premier démarrage quand le volume est vide.
- L’utilisateur applicatif (table `users`) et le reste des données sont créés par `data.sql` après la création des tables (grâce à `spring.jpa.defer-datasource-initialization=true`).

