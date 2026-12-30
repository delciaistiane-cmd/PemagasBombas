# Fase 1: compilar o projecto
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -q -DskipTests package

# Fase 2: servidor Tomcat com a aplicação na raiz do site
FROM tomcat:10.1-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/* \
 && sed -i 's#</Host>#<Valve className="org.apache.catalina.valves.RemoteIpValve" protocolHeader="X-Forwarded-Proto" />\n</Host>#' /usr/local/tomcat/conf/server.xml
COPY --from=build /app/target/PemagaBombas.war /usr/local/tomcat/webapps/ROOT.war
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh
ENV MAPEGAS_DATA=/data
VOLUME /data
EXPOSE 8080
ENTRYPOINT ["/docker-entrypoint.sh"]
