@echo off
setlocal

set "MAVEN_VERSION=3.9.6"
set "MAVEN_HOME=%CD%\.maven"
set "MAVEN_URL=https://archive.apache.org/dist/maven/maven-3/%MAVEN_VERSION%/binaries/apache-maven-%MAVEN_VERSION%-bin.zip"

if not exist "%MAVEN_HOME%" (
    echo Downloading Maven %MAVEN_VERSION%...
    powershell -Command "New-Item -ItemType Directory -Force -Path '%MAVEN_HOME%'; $tempZip = [IO.Path]::Combine([IO.Path]::GetTempPath(), 'maven.zip'); Invoke-WebRequest -Uri '%MAVEN_URL%' -OutFile $tempZip -UseBasicParsing; Expand-Archive -Path $tempZip -DestinationPath '%MAVEN_HOME%' -Force; Remove-Item $tempZip"
)

for /f "delims=" %%i in ('dir /b /s "%MAVEN_HOME%\mvn.cmd" 2^>nul') do (
    set "MVN_EXECUTABLE=%%i"
    goto :found
)

:found
if "%MVN_EXECUTABLE%"=="" (
    echo Failed to find mvn.cmd in %MAVEN_HOME%
    exit /b 1
)

"%MVN_EXECUTABLE%" %*
