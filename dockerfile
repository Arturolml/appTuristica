# 1. Selecciona una imagen base ligera con JRE (no necesitas el JDK completo)
# Eclipse Temurin es una distribución de OpenJDK muy recomendada y estable.
FROM eclipse-temurin:17-jre-alpine

# 2. Establece un directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copia tu archivo .jar al contenedor
# Sintaxis: COPY [nombre-en-tu-pc] [nombre-en-el-contenedor]
COPY microservicios-demo-1.0-SNAPSHOT.jar app.jar

# 4. (Opcional) Expón el puerto que usa tu app (ej. 8080 para Spring Boot)
EXPOSE 8080

# 5. Define el comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]