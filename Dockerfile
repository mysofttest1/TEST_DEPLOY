# Use OpenJDK 17 base image (adjust if you use another version)
FROM eclipse-temurin:17-jdk-jammy

# Set the working directory in the container
WORKDIR /app

# Copy only the pom.xml and src first for better caching (optional for faster builds)
COPY pom.xml .
COPY src ./src

# Build the project inside Docker (optional: skip if you already have jar)
# RUN ./mvnw clean package -DskipTests

# Copy the built jar into the container
# Assuming your jar name is target/myapp.jar
COPY target/*.jar app.jar

# Expose the port your Spring Boot app runs on
EXPOSE 8086

# Run the Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
