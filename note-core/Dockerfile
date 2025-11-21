# ---- Build stage ----
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copier le pom pour profiter du cache et pré-télécharger les dépendances
COPY pom.xml ./
RUN mvn -B -q -e dependency:go-offline

# Copier les sources et builder le jar
COPY src ./src
RUN mvn -B -q -DskipTests package

# ---- Runtime stage ----
FROM eclipse-temurin:21-jre
WORKDIR /app

# Créer un utilisateur non-root
RUN useradd -r -u 1001 appuser && mkdir -p /app && chown -R appuser:appuser /app
USER appuser

# Copier le jar depuis l’étape de build
COPY --from=build /app/target/*.jar /app/app.jar

EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]

