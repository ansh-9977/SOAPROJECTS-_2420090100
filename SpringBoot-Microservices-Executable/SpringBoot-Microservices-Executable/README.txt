SPRING BOOT MICROSERVICES PROJECT
Java: 17
Spring Boot: 4.0.7
Spring Cloud: 2025.1.2

SERVICES
Eureka Server       : 8761
API Gateway         : 8080
Addition Service    : 8081
Multiplication      : 8082

EASIEST WAY TO RUN ON WINDOWS
1. Install/use JDK 17 and make sure JAVA_HOME is configured.
2. Extract this ZIP.
3. Double-click run-all.bat.
4. Wait for all four terminal windows to finish starting.
5. Open http://localhost:8761 and verify ADDITIONSERVICE, MULTIPLICATIONSERVICE and APIGATEWAY appear.

TEST DIRECTLY
http://localhost:8081/addition/add?a=10&b=20        => 30
http://localhost:8082/multiplication/mul?a=10&b=20 => 200

TEST THROUGH API GATEWAY
http://localhost:8080/addition/add?a=10&b=20        => 30
http://localhost:8080/multiplication/mul?a=10&b=20 => 200

WHAT WAS FIXED
- Rebuilt the missing Eureka Server source project.
- Added Eureka Client dependencies/configuration to Addition Service.
- Added Eureka Client dependencies/configuration to Multiplication Service.
- Preserved API Gateway Eureka discovery and routes.
- Added Maven Wrapper to Eureka Server.
- Added run-all.bat to launch all services in the correct order.

NOTE
The supplied upload contained compiled output for some projects, but the Eureka source files were missing. This package reconstructs Eureka and corrects the service-discovery configuration. The sandbox used to prepare this ZIP could not download Maven dependencies from Maven Central, so the final Maven build could not be executed here. On your internet-connected Windows machine, mvnw.cmd will download Maven/dependencies automatically on first run.
