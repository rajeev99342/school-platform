# syntax=docker/dockerfile:1
# Local Keycloak with the phone-otp extension (ADR-025). Build context: the repository root
# (see compose.yaml); Dockerfile.dockerignore keeps the context to the wrapper and this module.
# A compile error or a missing JAR fails the image build instead of starting Keycloak without it.

FROM eclipse-temurin:21-jdk-noble AS build
# The wrapper verifies the pinned SHA-256 of the Maven .zip; without unzip it would fetch the .tar.gz.
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY backend/mvnw backend/mvnw
COPY backend/.mvn backend/.mvn
COPY keycloak-extensions/sms-otp/pom.xml keycloak-extensions/sms-otp/pom.xml
COPY keycloak-extensions/sms-otp/src keycloak-extensions/sms-otp/src
# Unit tests run here; the Testcontainers integration test needs Docker and runs in CI (verify).
RUN --mount=type=cache,target=/root/.m2 \
    backend/mvnw -B -ntp -f keycloak-extensions/sms-otp/pom.xml package -DskipITs

FROM quay.io/keycloak/keycloak:26.8.1
COPY --from=build /src/keycloak-extensions/sms-otp/target/keycloak-sms-otp.jar /opt/keycloak/providers/keycloak-sms-otp.jar
# Fails the image build if Keycloak cannot load the provider JAR.
RUN /opt/keycloak/bin/kc.sh build
