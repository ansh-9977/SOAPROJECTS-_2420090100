@echo off
set "ROOT=%~dp0"
echo Starting Eureka Server...
start "Eureka Server" /D "%ROOT%eurekaserver" cmd /k "mvnw.cmd spring-boot:run"
timeout /t 15 /nobreak >nul

echo Starting Addition and Multiplication services...
start "Addition Service" /D "%ROOT%additionservice" cmd /k "mvnw.cmd spring-boot:run"
start "Multiplication Service" /D "%ROOT%multiplicationservice" cmd /k "mvnw.cmd spring-boot:run"
timeout /t 10 /nobreak >nul

echo Starting API Gateway...
start "API Gateway" /D "%ROOT%apigateway" cmd /k "mvnw.cmd spring-boot:run"

echo.
echo All four services have been launched.
echo Eureka Dashboard: http://localhost:8761
echo Addition via Gateway: http://localhost:8080/addition/add?a=10^&b=20
echo Multiplication via Gateway: http://localhost:8080/multiplication/mul?a=10^&b=20
pause
