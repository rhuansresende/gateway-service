FROM eclipse-temurin:21-jdk-jammy

WORKDIR /app

COPY target/gateway-service*.jar app.jar

EXPOSE 8080

ENV SPRING_PROFILES_ACTIVE=docker

ENTRYPOINT ["java","-jar","app.jar"]