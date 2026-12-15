# Use a modern, supported Debian base image
FROM python:3.11-slim-bookworm

# set work directory
WORKDIR /django

# set environment variables
ENV PYTHONDONTWRITEBYTECODE = 1
ENV PYTHONUNBUFFERED = 1

# Install system dependencies for mysqlclient, psycopg2, and other C-extensions
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Upgrade pip
RUN pip install --upgrade pip

# Copy requirements first to leverage Docker cache
COPY requirements.txt requirements.txt

# Install Python dependencies
RUN pip install -r requirements.txt

# Copy the rest of the project
COPY . .

# Expose port
EXPOSE 8000

# Start server (Note: For production on Render, consider using gunicorn later)
CMD python manage.py runserver 0.0.0.0:8000
