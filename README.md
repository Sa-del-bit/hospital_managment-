# Hospital Management System - Backend

A Dockerized hospital management backend system built with Spring Boot, featuring user authentication and designed for easy deployment with Docker and Docker Compose.

## Features

- User authentication (signup and login)
- RESTful API design
- JWT token-based security
- MySQL database integration
- Docker containerization
- Docker Compose orchestration with volumes for data persistence

## Prerequisites

- Java 21
- Maven
- Docker
- Docker Compose

## Technologies Used

- Spring Boot 3.4.10
- Spring Security
- Spring Data JPA
- MySQL 8.0
- JWT for authentication
- Docker
- Docker Compose

## API Endpoints

- `POST /auth/signup` - Register a new user
- `POST /auth/login` - Login with existing credentials

## Docker Deployment

This application is fully containerized and can be easily deployed using Docker Compose.

### Quick Start

1. Clone the repository
2. Navigate to the project directory
3. Run the following command:
   ```bash
   docker-compose up -d
   ```

The application will be available at `http://localhost:8081`

### Docker Compose Services

- **MySQL Database**: Running on port 3307
- **Hospital Backend Application**: Running on port 8081

### Volumes

- `db_data`: Persists MySQL database files
- `app_logs`: Reserved for application logs

## Manual Deployment (Without Docker)

1. Set up a MySQL database named "hospital"
2. Update `src/main/resources/application.properties` with your database credentials
3. Run the application:
   ```bash
   mvn spring-boot:run
   ```

## Configuration

Environment variables can be adjusted in the `docker-compose.yml` file:
- Database credentials
- Port mappings
- JVM options

## Troubleshooting

Common issues and solutions are documented in the Docker deployment section of this README.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.