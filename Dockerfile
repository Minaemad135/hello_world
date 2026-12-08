# Build stage with Java 25
FROM maven:3.9-eclipse-temurin-25 AS build
COPY . .
RUN mvn clean package -DskipTests

# Run stage with Java 25
FROM eclipse-temurin:25-jdk-alpine
COPY --from=build /target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-Xmx350m","-jar","app.jar"]
