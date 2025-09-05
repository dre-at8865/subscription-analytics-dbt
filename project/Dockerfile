FROM python:3.11-slim

RUN apt-get update && apt-get install -y git

WORKDIR /app
COPY . .

ENV DBT_PROFILES_DIR=/app
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

