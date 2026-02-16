# Frontend Docker Instructions

This directory contains the Flutter web frontend for the Temperature Converter application.

## Building the Docker Image

```bash
docker build -t tempconv-frontend .
```

## Running the Container

```bash
docker run -p 3000:80 tempconv-frontend
```

The frontend will be available at http://localhost:3000

## Multi-Stage Build

This Dockerfile uses a multi-stage build process:

1. **Stage 1 (Build)**: Uses the Flutter SDK to build the web application
2. **Stage 2 (Serve)**: Uses Nginx Alpine to serve the static files

This approach keeps the final image small (~50MB) since it doesn't include the Flutter SDK.

## Configuration

### Nginx Configuration

The `nginx.conf` file includes:
- Gzip compression for better performance
- Security headers
- Static asset caching
- Flutter web routing support
- Health check endpoint at `/health`

### Environment Variables

To connect to a different backend, update the `_baseUrl` in `lib/main.dart` before building.

## Docker Compose

To run both frontend and backend together, see the `docker-compose.yml` file in the root directory.

## Production Considerations

For production deployments:
1. Configure proper CORS settings on the backend
2. Use HTTPS with proper SSL certificates
3. Set appropriate cache headers
4. Consider using a CDN for static assets
5. Configure backend URL via environment variables
