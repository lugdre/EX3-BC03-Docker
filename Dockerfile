# Exo.3, première partie : à compléter (les TODO).
# Deux étapes : construire le jar avec un JDK et Maven, puis le faire tourner avec un JRE, sans root.
# Modèle : la slide « Le build multi-stage ».

# Étape 1 : construire le jar
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN ./mvnw -B dependency:go-offline
COPY src/ src/
RUN ./mvnw -B package -DskipTests


# Étape 2 : faire tourner le jar (pas la variante alpine : elle ne tourne pas sur les Mac Apple Silicon)
FROM eclipse-temurin:17-jre
RUN groupadd --system app && useradd --system --gid app app
WORKDIR /app
COPY --from=build /src/target/*.jar app.jar
USER app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
