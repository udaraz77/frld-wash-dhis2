# FRLD WASH DHIS2

A Dockerized DHIS2 deployment for the FRLD WASH project. This setup runs DHIS2 Core with PostgreSQL/PostGIS and Nginx as a reverse proxy.

## Architecture

| Service | Image | Port |
|---------|-------|------|
| **PostgreSQL + PostGIS** | `postgis/postgis:15-3.3-alpine` | 5432 (internal) |
| **DHIS2 Core** | `dhis2/core:2.41.4` | 8080 |
| **Nginx** (reverse proxy) | `nginx:stable-alpine` | 80 |

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running
- At least **8 GB RAM** allocated to Docker (DHIS2 requires `-Xmx8g`)

## How to Run

### 1. Clone the Repository

```bash
git clone https://github.com/udaraz77/frld-wash-dhis2.git
cd frld-wash-dhis2
```

### 2. Start the Services

```bash
cd docker
docker compose up -d
```

This will:
- Pull all required Docker images
- Initialize the PostgreSQL database with the `dhis` user, `dhis2` database, and PostGIS extension
- Start DHIS2 Core (takes ~40–60 seconds to fully boot)
- Start Nginx reverse proxy

### 3. Access DHIS2

| URL | Description |
|-----|-------------|
| `http://localhost` | Via Nginx reverse proxy |
| `http://localhost:8080` | Direct access to DHIS2 |

### 4. Default Login Credentials

| Field | Value |
|-------|-------|
| Username | `admin` |
| Password | `district` |

## Stopping the Services

```bash
cd docker
docker compose down
```

To stop and **remove all data** (fresh start):

```bash
cd docker
docker compose down -v
```

## Project Structure

```
frld-wash-dhis2/
└── docker/
    ├── .env                    # Database password
    ├── dhis.conf               # DHIS2 application configuration
    ├── docker-compose.yml      # Docker Compose (db, dhis2, nginx)
    ├── nginx/
    │   └── dhis2.conf          # Nginx reverse proxy configuration
    └── postgres/
        └── init.sql            # Database initialization script
```

## Configuration

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `DHIS2_DB_PASSWORD` | `dhis_dev_pass` | PostgreSQL password for the DHIS2 database |

### DHIS2 Config (`dhis.conf`)

The DHIS2 configuration file is mounted read-only into the container at `/opt/dhis2/dhis.conf`. Key settings:

- **Database**: Connects to PostgreSQL via the Docker network (`db:5432/dhis2`)
- **Server**: Runs on port 8080, no HTTPS (terminated at Nginx if needed)
- **File storage**: Stored at `/opt/dhis2/files` inside the container
