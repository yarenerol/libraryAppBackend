# FROM maven AS build

# WORKDIR /app

# COPY ./pom.xml /app
# COPY ./src /app/src

# RUN mvn clean package -Dmaven.test.skip=true

# FROM openjdk

# WORKDIR /app

# COPY --from=build /app/target/*.jar app.jar

# EXPOSE 8080

# CMD ["java", "-jar", "app.jar"]
# ---- Build stage ----
FROM maven:3.8.8-eclipse-temurin-17 AS build
WORKDIR /app

# Bağımlılık cache'i
COPY pom.xml .
RUN mvn dependency:go-offline

COPY src ./src

RUN mvn clean package -Dmaven.test.skip=true

FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]