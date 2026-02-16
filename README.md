# TempConvert Pro - Temperature Conversion Application

A modern, professional temperature conversion web application with a Go backend API and Flutter web frontend.

## Architecture

- **Backend**: Go HTTP server providing temperature conversion REST API
- **Frontend**: Flutter web application with professional UI design
- **Deployment**: Docker containers with Nginx serving the frontend

## Features

- Convert between Celsius and Fahrenheit
- Modern, responsive UI with Material Design 3
- Select input unit (Celsius or Fahrenheit)
- Real-time conversion via REST API
- Professional gradient design
- Mobile and desktop responsive

## Quick Start with Docker Compose

The easiest way to run the entire application:

```bash
# Build and start both frontend and backend
docker-compose up --build

# Or run in detached mode
docker-compose up -d --build
```

Then open your browser to:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080

To stop the services:
```bash
docker-compose down
```

## Running Services Individually

### Backend

```bash
cd backend
docker build -t tempconv-backend .
docker run -p 8080:8080 tempconv-backend
```

Or without Docker:
```bash
cd backend
go run main.go
```

### Frontend

```bash
cd frontend
docker build -t tempconv-frontend .
docker run -p 3000:80 tempconv-frontend
```

Or without Docker:
```bash
cd frontend
flutter pub get
flutter run -d chrome
```

## API Endpoints

### Convert Celsius to Fahrenheit

**POST** `/celsius-to-fahrenheit`
```json
{
  "temperature": 25
}
```

Response:
```json
{
  "input": 25,
  "output": 77,
  "input_unit": "Celsius",
  "output_unit": "Fahrenheit"
}
```

### Convert Fahrenheit to Celsius

**POST** `/fahrenheit-to-celsius`
```json
{
  "temperature": 77
}
```

Response:
```json
{
  "input": 77,
  "output": 25,
  "input_unit": "Fahrenheit",
  "output_unit": "Celsius"
}
```

## Project Structure

```
TempConv1/
├── backend/
│   ├── main.go           # Go API server
│   ├── Dockerfile        # Backend container config
│   └── README.md         # Backend documentation
├── frontend/
│   ├── lib/
│   │   └── main.dart     # Flutter app code
│   ├── Dockerfile        # Frontend container config
│   ├── nginx.conf        # Nginx configuration
│   └── DOCKER.md         # Frontend Docker docs
├── docker-compose.yml    # Multi-container orchestration
└── README.md            # This file
```

## Development

### Prerequisites

- **Backend**: Go 1.21 or later
- **Frontend**: Flutter 3.10.8 or later
- **Docker**: Docker 20.10 or later (optional)

### Backend Development

```bash
cd backend
go mod download
go run main.go
```

### Frontend Development

```bash
cd frontend
flutter pub get
flutter run -d chrome
```

The Flutter app will hot reload on changes.

## Docker Images

The multi-stage Docker builds create optimized images:

- **Backend**: ~20MB (Alpine-based)
- **Frontend**: ~50MB (Nginx Alpine serving static files)

## Production Deployment

For production environments:

1. **Update Backend URL**: Modify `_baseUrl` in frontend to point to your production backend
2. **Enable CORS**: Configure CORS headers on the backend
3. **HTTPS**: Use a reverse proxy (nginx, Caddy) with SSL certificates
4. **Environment Variables**: Externalize configuration
5. **Monitoring**: Add health checks and logging
6. **Scaling**: Use orchestration (Kubernetes, Docker Swarm)

## Technologies Used

- **Backend**: Go, net/http
- **Frontend**: Flutter (Dart), Material Design 3
- **Web Server**: Nginx
- **Containerization**: Docker, Docker Compose

## License

MIT License

## Author

Distributed Systems Course Project
