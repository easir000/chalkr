# CHANGE THIS LINE:
# FROM python:3.11.0-slim-buster
FROM python:3.11-slim-bookworm

# set work directory
WORKDIR /django

# set environment variables
ENV PYTHONDONTWRITEBYTECODE = 1
ENV PYTHONUNBUFFERED = 1

# Install system dependencies for mysqlclient and other packages
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# install dependencies
RUN pip install --upgrade pip

# copy requirements first to leverage Docker cache
COPY requirements.txt requirements.txt

# run this command to install all dependencies
RUN pip install -r requirements.txt

# copy whole project to your docker home directory.
COPY . .

# port where the Django app runs
EXPOSE 8000

# start server
CMD python manage.py runserver 0.0.0.0:8000
