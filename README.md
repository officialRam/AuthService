# AuthService

A Spring Boot-based authentication service with Apache Kafka integration.

## Technologies

- Java 21
- Spring Boot
- Spring Security
- Spring Data JPA
- MySQL
- Apache Kafka
- Gradle
- Prometheus
- Grafana

## Architecture

```text
MacBook
  |
  | Spring Boot Authentication Service
  | Kafka Producer
  |
  v
Ubuntu VM 1
  |
  | Apache Kafka Broker
  | Topic: testy
  |
  v
Ubuntu VM 2
  |
  | Spring Boot Kafka Consumer
```

## Features

- User authentication and authorization
- MySQL database integration
- JWT-based security
- Kafka event publishing
- Distributed Kafka messaging
- Application monitoring using Actuator and Prometheus

## Running locally

1. Configure Java 21.
2. Configure MySQL credentials using environment variables.
3. Configure Kafka bootstrap servers.
4. Run the application using:

```bash
./gradlew bootRun
```

## Future Improvements

- Kafka retry and dead-letter topics
- JSON-based event messaging
- Docker deployment
- Automated testing
