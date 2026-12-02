FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B package

FROM eclipse-temurin:21-jre
RUN useradd --system --uid 10053 --no-create-home vpnoverdns
COPY --from=build /src/target/vpnoverdns-server.jar /opt/vpnoverdns/server.jar
USER vpnoverdns
# Small heap: the server only holds messages in transit and open relays.
ENV JAVA_TOOL_OPTIONS="-Xms32m -Xmx160m -Xss512k -XX:+UseSerialGC -XX:MaxMetaspaceSize=64m"
EXPOSE 53/udp 53/tcp
ENTRYPOINT ["java", "-jar", "/opt/vpnoverdns/server.jar"]
