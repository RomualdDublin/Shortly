FROM eclipse-temurin:21-jdk AS build
WORKDIR /workspace

COPY mvnw pom.xml ./
COPY .mvn .mvn
RUN chmod +x mvnw && ./mvnw dependency:go-offline -B

COPY src src
RUN ./mvnw package -DskipTests -B

FROM eclipse-temurin:21-jre-alpine AS runtime
WORKDIR /app

RUN addgroup -S shortly && adduser -S shortly -G shortly

COPY --from=build /workspace/target/*.jar app.jar
RUN chown shortly:shortly app.jar

USER shortly
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]

