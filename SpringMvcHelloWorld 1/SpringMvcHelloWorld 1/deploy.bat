@echo off

call mvn clean package
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

copy /Y "target\SpringMvcHelloWorld.war" "C:\Users\Dell\Downloads\apache-tomcat-11.0.18-windows-x64\apache-tomcat-11.0.18\webapps\SpringMvcHelloWorld.war"



