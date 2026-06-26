# ── STAGE 1: Build con Maven ──────────────────────────────────────────────────
FROM maven:3.9.6-eclipse-temurin-17 AS build

WORKDIR /app

# Copiar pom.xml primero para cachear dependencias
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copiar código fuente y compilar
COPY src ./src
RUN mvn clean package -DskipTests -B

# ── STAGE 2: Deploy en Tomcat ─────────────────────────────────────────────────
FROM tomcat:10.1-jdk17-temurin

# Limpiar webapps por defecto de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copiar el WAR generado como ROOT.war (para que sirva en /)
COPY --from=build /app/target/transporte-vip.war /usr/local/tomcat/webapps/ROOT.war

# Render usa la variable PORT, Tomcat escucha en 8080 por defecto
EXPOSE 8080

CMD ["catalina.sh", "run"]
