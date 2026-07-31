FROM maven:3.8.5-openjdk-8 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests
FROM tomcat:9.0-jre8-alpine
RUN rm -rf /usr/local/tomcat/webapps/ROOT
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
ENV CATALINA_OPTS="-Xmx300m -XX:MaxMetaspaceSize=128m"
CMD sed -i -e "s/8080/${PORT:-8080}/g" /usr/local/tomcat/conf/server.xml && catalina.sh run