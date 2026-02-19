# TrailMate Backend

Spring Boot REST API backend for the TrailMate hiking companion mobile app.

## Technology Stack

- **Spring Boot 3.2.2** - Core framework
- **Spring Data JPA** - Database access
- **PostgreSQL** - Database
- **Lombok** - Reduce boilerplate
- **Maven** - Build tool

## Prerequisites

- **Java 17+** installed
- **Maven 3.6+** installed
- **PostgreSQL** database running

## Configuration

Edit `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/trailmate
spring.datasource.username=postgres
spring.datasource.password=your_password_here
```

## Running the Application

```bash
cd trailmate-backend

# Install dependencies and run
mvn spring-boot:run
```

The server will start on `http://localhost:8080`

## API Endpoints

### Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/register` | Register new user |
| POST | `/api/auth/login` | User login |

### Users
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/users/{id}` | Get user by ID |
| GET | `/api/users/email/{email}` | Get user by email |

### Trails
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/trails` | Get all trails |
| GET | `/api/trails/{id}` | Get trail by ID |
| GET | `/api/trails/difficulty/{difficulty}` | Filter by difficulty |
| GET | `/api/trails/search?name={name}` | Search trails |
| POST | `/api/trails` | Create trail |
| PUT | `/api/trails/{id}` | Update trail |
| DELETE | `/api/trails/{id}` | Delete trail |

### Group Hikes
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/group-hikes` | Get all group hikes |
| GET | `/api/group-hikes/upcoming` | Get upcoming hikes |
| GET | `/api/group-hikes/{id}` | Get hike by ID |
| POST | `/api/group-hikes` | Create group hike |
| PUT | `/api/group-hikes/{id}` | Update group hike |
| DELETE | `/api/group-hikes/{id}` | Delete group hike |

### Partners
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/partners` | Get all partners |
| GET | `/api/partners/{id}` | Get partner by ID |
| GET | `/api/partners/verified` | Get verified partners |
| GET | `/api/partners/search?location={location}` | Search by location |
| POST | `/api/partners` | Create partner |
| DELETE | `/api/partners/{id}` | Delete partner |

## Example Requests

### Register a user
```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","password":"password123"}'
```

### Login
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@example.com","password":"password123"}'
```

### Get all trails
```bash
curl http://localhost:8080/api/trails
```
