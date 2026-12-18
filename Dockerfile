FROM gradle:6.8-jdk11 AS build
COPY --chown=gradle:gradle . /home/gradle/src
WORKDIR /home/gradle/src
RUN gradle bootJar --no-daemon

FROM eclipse-temurin:11-jre
COPY --from=build /home/gradle/src/build/libs/*.jar /app/app.jar

