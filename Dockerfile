# Build Stage
FROM maven:3.9.3-eclipse-temurin-20 AS build
WORKDIR /app

# Copia pom.xml e código-fonte
COPY pom.xml .
COPY src ./src

# Build do projeto (skip testes)
RUN mvn clean package -DskipTests

# Run Stage
FROM eclipse-temurin:20-jdk
WORKDIR /app

# Copia o JAR gerado
COPY --from=build /app/target/user-service-0.0.1-SNAPSHOT.jar app.jar

# Start do app
ENTRYPOINT ["java", "-jar", "app.jar"]
