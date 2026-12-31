

# Use Java 17
FROM eclipse-temurin:17-jdk

# Set working directory
WORKDIR /app

# Copy JAR file
COPY target/*.jar app.jar

# Expose application port
EXPOSE 8761

# Run Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
