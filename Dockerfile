FROM ubuntu:latest
LABEL authors="Alns1"


RUN apt-get update
RUN apt-get install openjdk-17-jdk -y
COPY target .
RUN apt-get install maven -y
RUN mvn clean install

EXPOSE 8080

COPY --from=build /target/todolist-1.0.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
