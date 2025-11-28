# ========= Etapa 1: Build con Maven =========
FROM maven:3.9-eclipse-temurin-17 AS build

# Directorio de trabajo
WORKDIR /app

# Copiamos pom y código fuente
COPY pom.xml .
COPY src ./src

# Compilamos el proyecto y generamos el .jar
RUN mvn -B -DskipTests clean package

# ========= Etapa 2: Imagen ligera para correr la app =========
FROM eclipse-temurin:17-jre

WORKDIR /app

# Copiamos el .jar construido en la etapa anterior
# Usamos comodín por si cambia el nombre del jar
COPY --from=build /app/target/*.jar app.jar

# Render asigna el puerto con la variable de entorno PORT
EXPOSE 8080

# Por si quieres pasar opciones extra a la JVM
ENV JAVA_OPTS=""

# IMPORTANTE: usar $PORT para que Render lo inyecte
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -Dserver.port=$PORT -jar app.jar"]