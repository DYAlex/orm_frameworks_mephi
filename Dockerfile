# 1. Этап сборки (Maven внутри контейнера)
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
# Копируем только POM сначала (для кэширования)
COPY pom.xml .
RUN mvn dependency:go-offline -B
# Копируем исходники
COPY src ./src
# Собираем JAR
RUN mvn clean package -DskipTests

# 2. Этап запуска
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
# Копируем JAR из этапа сборки
COPY --from=builder /app/target/*.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
