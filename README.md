# Hospital Management System - Docker Deployment

This guide explains how to deploy the Hospital Management System backend using Docker with volumes for data persistence.

## Prerequisites

- Docker installed on your machine
- Docker Compose installed (usually comes with Docker Desktop)

## Deployment Instructions

1. **Build and Start Services**

   From the project root directory, run:
   ```bash
   docker-compose up -d
   ```

   This command will:
   - Build the hospital backend application
   - Start a MySQL database container
   - Start the hospital backend application container
   - Create volumes for data persistence

2. **Access the Application**

   Once deployed, the application will be accessible at:
   ```
   http://localhost:8081
   ```

   The API endpoints include:
   - POST `/auth/signup` - Register a new user
   - POST `/auth/login` - Login with existing credentials

3. **View Container Logs**

   To monitor the application logs:
   ```bash
   docker-compose logs -f hospital-backend
   ```

   To monitor database logs:
   ```bash
   docker-compose logs -f db
   ```

4. **Stop Services**

   To stop all services:
   ```bash
   docker-compose down
   ```

   To stop services and remove volumes (WARNING: This will delete all data):
   ```bash
   docker-compose down -v
   ```

## Volumes

This deployment uses named volumes for data persistence:

1. **db_data**: Stores the MySQL database files
2. **app_logs**: Reserved for application logs (if configured)

These volumes ensure that data persists even when containers are stopped or removed.

## Configuration

Environment variables can be adjusted in the `docker-compose.yml` file:

- Database credentials
- Port mappings
- JVM options

## Troubleshooting

1. **Docker Not Running**: Make sure Docker Desktop is installed and running. On Windows, ensure that Docker Desktop is set to use Windows containers if you're on Windows, or that WSL 2 is properly configured for Linux containers.

2. **Port Conflicts**: If ports 8081 or 3306 are already in use, modify the port mappings in `docker-compose.yml`.

3. **Database Connection Issues**: Ensure the database service is healthy before the application attempts to connect.

4. **First-Time Setup**: On first run, the database will be initialized automatically.

5. **Windows-Specific Issues**:
   - Make sure Docker Desktop is running
   - Check if you're using the correct Docker engine (Windows containers vs Linux containers)
   - Ensure that file sharing is enabled for the drive containing this project
   - Try restarting Docker Desktop if you encounter connection issues

## Useful Commands

- View running containers: `docker-compose ps`
- Access database shell: `docker-compose exec db mysql -u root -p`
- Access application shell: `docker-compose exec hospital-backend sh`

## Manual Deployment (Without Docker)

If you're unable to use Docker, you can run the application directly:

1. Make sure you have Java 21 and Maven installed
2. Set up a MySQL database with name "hospital"
3. Update `application.properties` with your database credentials
4. Run the application:
   ```bash
   mvn spring-boot:run
   ```

The application will start on port 8081.