# Bajaj Finserv Health Qualifier - Java Spring Boot Application

## Overview
This Spring Boot application automatically executes the qualifier flow on startup:
1. Sends POST request to generate webhook
2. Solves SQL problem based on registration number
3. Submits solution using JWT token

## Requirements
- Java 17 or higher
- Maven 3.6 or higher

## Build and Run

### Prerequisites
- Java 17 or higher installed
- JAVA_HOME environment variable set

### Option 1: Using Maven Wrapper (Recommended)
```cmd
# Build the project
.\mvnw.cmd clean package

# Run the JAR file
java -jar target\qualifier-1.0.0.jar
```

### Option 2: Using Maven Wrapper with Spring Boot Plugin
```cmd
.\mvnw.cmd spring-boot:run
```

### Option 3: Using System Maven (if installed)
```cmd
mvn clean package
java -jar target\qualifier-1.0.0.jar
```

### Quick Start
1. Open Command Prompt in project directory
2. Run: `.\mvnw.cmd clean package`
3. Run: `java -jar target\qualifier-1.0.0.jar`
4. Check console output for execution results

## Application Flow
1. **Startup**: Application automatically triggers the qualifier flow
2. **Webhook Generation**: POST to `https://bfhldevapigw.healthrx.co.in/hiring/generateWebhook/JAVA`
3. **SQL Problem Solving**: Determines question based on regNo last two digits (odd/even)
4. **Solution Submission**: POST to `https://bfhldevapigw.healthrx.co.in/hiring/testWebhook/JAVA`

## Configuration
- Registration Number: REG12347 (odd - Question 1)
- Name: John Doe
- Email: john@example.com

## Notes
- No controllers/endpoints trigger the flow - it runs automatically on startup
- Uses RestTemplate for HTTP requests
- JWT token from webhook response is used for solution submission
- SQL solutions are placeholder implementations - replace with actual solutions from Google Drive links