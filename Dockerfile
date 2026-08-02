# ---------- Build stage ----------
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copy pom first so dependencies are cached between builds
COPY pom.xml .
RUN mvn -q dependency:go-offline

# Now copy the rest of the source and build
COPY src src
RUN mvn -q clean package -DskipTests

# ---------- Run stage ----------
FROM eclipse-temurin:21-jre
WORKDIR /app
VOLUME /tmp

COPY --from=build /app/target/*.jar app.jar

# Render assigns the PORT env var at runtime; application.properties already
# reads server.port=${PORT:8080}, so no extra config is needed here.
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]