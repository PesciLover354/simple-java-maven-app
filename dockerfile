FROM maven:4.0.0-rc-7-eclipse-temurin-21-alpine AS build
WORKDIR /tmp
COPY pom.xml .
COPY src/ src/
RUN ["mvn", "--batch-mode", "release:update-versions", "-DdevelopmentVersion=1.0.$PATCH_NUM-SNAPSHOT"]
RUN ["mvn", "clean", "package"]

FROM openjdk:29-ea-slim-trixie
WORKDIR /tmp
COPY --from=build /tmp/target/my-app.jar .
CMD ["java", "-jar", "my-app.jar"]




