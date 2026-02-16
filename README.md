# 🛒 WordPress + WooCommerce Development Environment (Docker)

A local development environment for WordPress with WooCommerce powered by Docker.

This project allows you to quickly spin up a fully functional WordPress + WooCommerce setup ready for theme, plugin, or custom WooCommerce development.

---

## 🚀 Features

- WordPress (php8.2-apache)
- MySQL 8
- WP-CLI integrated
- Automatic WooCommerce installation
- Persistent database volume
- `wp-content` mounted for local development
- Idempotent installation script (safe to re-run)

---

## 📁 Project Structure

```
.
├── docker-compose.yml
├── Dockerfile
├── install.sh
└── web/
    └── wp-content/
```


---

## 🔧 Requirements

- Docker
- Docker Compose

## Verify installation:

```bash
docker --version
docker compose version
```

## 🏁 Initial Setup

1️⃣ Make the install script executable:

    chmod +x install.sh

2️⃣ Run the installer:

    ./install.sh

This will:

Start Docker containers

Wait for the database to be ready

Install WordPress (if not already installed)

Install and activate WooCommerce

## 🌐 Access

http://localhost:8000

    Admin Credentials

    Username: admin

    Password: admin123