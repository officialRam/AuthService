@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem
@rem SPDX-License-Identifier: Apache-2.0
@rem

@if "%DEBUG%"=="" @echo off
@rem ##########################################################################
@rem
@rem  app startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables, and ensure extensions are enabled
setlocal EnableExtensions

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
@rem This is normally unused
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%..

@rem Resolve any "." and ".." in APP_HOME to make it shorter.
for %%i in ("%APP_HOME%") do set APP_HOME=%%~fi

@rem Add default JVM options here. You can also use JAVA_OPTS and APP_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS=

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if %ERRORLEVEL% equ 0 goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\lib\app-plain.jar;%APP_HOME%\lib\spring-boot-starter-actuator-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-data-jpa-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-oauth2-resource-server-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-security-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-webmvc-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-micrometer-metrics-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-jdbc-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-jackson-4.2.0.jar;%APP_HOME%\lib\spring-boot-starter-tomcat-4.2.0.jar;%APP_HOME%\lib\spring-cloud-starter-bootstrap-5.1.0.jar;%APP_HOME%\lib\spring-cloud-starter-5.1.0.jar;%APP_HOME%\lib\spring-boot-starter-4.2.0.jar;%APP_HOME%\lib\modelmapper-3.2.8.jar;%APP_HOME%\lib\guava-33.8.0-jre.jar;%APP_HOME%\lib\jjwt-impl-0.13.0.jar;%APP_HOME%\lib\jjwt-jackson-0.13.0.jar;%APP_HOME%\lib\jjwt-api-0.13.0.jar;%APP_HOME%\lib\mysql-connector-j-26.10.0.jar;%APP_HOME%\lib\jackson-core-2.21.8.jar;%APP_HOME%\lib\jackson-databind-2.21.8.jar;%APP_HOME%\lib\spring-boot-jackson-4.2.0.jar;%APP_HOME%\lib\jackson-core-3.1.8.jar;%APP_HOME%\lib\jackson-databind-3.1.8.jar;%APP_HOME%\lib\jackson-annotations-2.21.jar;%APP_HOME%\lib\spring-boot-starter-logging-4.2.0.jar;%APP_HOME%\lib\log4j-to-slf4j-2.26.1.jar;%APP_HOME%\lib\log4j-api-2.26.1.jar;%APP_HOME%\lib\micrometer-jakarta9-1.18.0.jar;%APP_HOME%\lib\spring-boot-micrometer-metrics-4.2.0.jar;%APP_HOME%\lib\spring-boot-data-jpa-4.2.0.jar;%APP_HOME%\lib\spring-boot-hibernate-4.2.0.jar;%APP_HOME%\lib\hibernate-core-7.4.15.Final.jar;%APP_HOME%\lib\micrometer-core-1.18.0.jar;%APP_HOME%\lib\spring-boot-webmvc-4.2.0.jar;%APP_HOME%\lib\spring-boot-http-converter-4.2.0.jar;%APP_HOME%\lib\spring-boot-security-oauth2-resource-server-4.2.0.jar;%APP_HOME%\lib\spring-boot-security-4.2.0.jar;%APP_HOME%\lib\spring-security-oauth2-resource-server-7.2.0.jar;%APP_HOME%\lib\spring-security-web-7.2.0.jar;%APP_HOME%\lib\spring-boot-servlet-4.2.0.jar;%APP_HOME%\lib\spring-webmvc-7.1.0.jar;%APP_HOME%\lib\spring-security-oauth2-jose-7.2.0.jar;%APP_HOME%\lib\spring-security-oauth2-core-7.2.0.jar;%APP_HOME%\lib\spring-boot-starter-tomcat-runtime-4.2.0.jar;%APP_HOME%\lib\spring-boot-tomcat-4.2.0.jar;%APP_HOME%\lib\spring-boot-web-server-4.2.0.jar;%APP_HOME%\lib\spring-web-7.1.0.jar;%APP_HOME%\lib\spring-boot-actuator-autoconfigure-4.2.0.jar;%APP_HOME%\lib\spring-boot-autoconfigure-4.2.0.jar;%APP_HOME%\lib\spring-boot-health-4.2.0.jar;%APP_HOME%\lib\spring-boot-jpa-4.2.0.jar;%APP_HOME%\lib\spring-boot-jdbc-4.2.0.jar;%APP_HOME%\lib\spring-boot-actuator-4.2.0.jar;%APP_HOME%\lib\spring-boot-data-commons-4.2.0.jar;%APP_HOME%\lib\spring-boot-sql-4.2.0.jar;%APP_HOME%\lib\spring-boot-transaction-4.2.0.jar;%APP_HOME%\lib\spring-boot-micrometer-observation-4.2.0.jar;%APP_HOME%\lib\spring-boot-persistence-4.2.0.jar;%APP_HOME%\lib\spring-boot-4.2.0.jar;%APP_HOME%\lib\spring-data-jpa-4.2.0.jar;%APP_HOME%\lib\spring-security-config-7.2.0.jar;%APP_HOME%\lib\spring-security-core-7.2.0.jar;%APP_HOME%\lib\spring-context-7.1.0.jar;%APP_HOME%\lib\micrometer-observation-1.18.0.jar;%APP_HOME%\lib\micrometer-commons-1.18.0.jar;%APP_HOME%\lib\spring-data-commons-4.2.0.jar;%APP_HOME%\lib\spring-aop-7.1.0.jar;%APP_HOME%\lib\spring-aspects-7.1.0.jar;%APP_HOME%\lib\spring-orm-7.1.0.jar;%APP_HOME%\lib\spring-jdbc-7.1.0.jar;%APP_HOME%\lib\spring-tx-7.1.0.jar;%APP_HOME%\lib\spring-beans-7.1.0.jar;%APP_HOME%\lib\spring-expression-7.1.0.jar;%APP_HOME%\lib\spring-core-7.1.0.jar;%APP_HOME%\lib\spring-cloud-context-5.1.0.jar;%APP_HOME%\lib\spring-cloud-commons-5.1.0.jar;%APP_HOME%\lib\spring-security-crypto-7.2.0.jar;%APP_HOME%\lib\aspectjweaver-1.9.27.jar;%APP_HOME%\lib\byte-buddy-1.18.17.jar;%APP_HOME%\lib\commons-logging-1.4.0.jar;%APP_HOME%\lib\jaxb-runtime-4.0.9.jar;%APP_HOME%\lib\jaxb-core-4.0.9.jar;%APP_HOME%\lib\txw2-4.0.9.jar;%APP_HOME%\lib\HikariCP-7.1.0.jar;%APP_HOME%\lib\jakarta.xml.bind-api-4.0.5.jar;%APP_HOME%\lib\angus-activation-2.0.3.jar;%APP_HOME%\lib\jakarta.activation-api-2.1.4.jar;%APP_HOME%\lib\jakarta.annotation-api-3.0.0.jar;%APP_HOME%\lib\jakarta.inject-api-2.0.1.jar;%APP_HOME%\lib\jakarta.persistence-api-3.2.0.jar;%APP_HOME%\lib\jakarta.transaction-api-2.0.1.jar;%APP_HOME%\lib\hibernate-models-1.1.2.jar;%APP_HOME%\lib\jboss-logging-3.6.3.Final.jar;%APP_HOME%\lib\jspecify-1.0.1.jar;%APP_HOME%\lib\logback-classic-1.6.6.jar;%APP_HOME%\lib\logback-core-1.6.6.jar;%APP_HOME%\lib\jul-to-slf4j-2.0.20.jar;%APP_HOME%\lib\slf4j-api-2.0.20.jar;%APP_HOME%\lib\snakeyaml-2.7.jar;%APP_HOME%\lib\tomcat-embed-websocket-11.0.27.jar;%APP_HOME%\lib\tomcat-embed-core-11.0.27.jar;%APP_HOME%\lib\tomcat-embed-el-11.0.27.jar;%APP_HOME%\lib\bcprov-jdk18on-1.86.jar;%APP_HOME%\lib\failureaccess-1.0.3.jar;%APP_HOME%\lib\listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar;%APP_HOME%\lib\error_prone_annotations-2.52.0.jar;%APP_HOME%\lib\j2objc-annotations-3.1.jar;%APP_HOME%\lib\HdrHistogram-2.2.2.jar;%APP_HOME%\lib\antlr4-runtime-4.13.2.jar;%APP_HOME%\lib\nimbus-jose-jwt-10.9.1.jar;%APP_HOME%\lib\istack-commons-runtime-4.1.2.jar


@rem Execute app
@rem endlocal doesn't take effect until after the line is parsed and variables are expanded
@rem which allows us to clear the local environment before executing the java command
endlocal & "%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %APP_OPTS%  -classpath "%CLASSPATH%" org.example.App %* & call :exitWithErrorLevel & goto exitWithErrorLevel

@rem This label must not be changed. We rely on old scripts being able to jump to this point.
:exitWithErrorLevel
@rem Use "%COMSPEC%" /c exit to allow operators to work properly in scripts
"%COMSPEC%" /c exit %ERRORLEVEL%
