# Base image highly optimized for size and compatibility
FROM python:3.10-slim

# Prevent python from producing pyc files and buffering stdout
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Working directory on cloud container
WORKDIR /app

# Install system dependencies (build-essential helps compile any heavy pip packages if binaries are missing)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy dependency requirements and install 
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy all application files (governed strictly by .dockerignore)
COPY . .

# Cloud platforms dynamically pass $PORT. We default to 8000 for local docker running
EXPOSE 8000

# Entry command launches the FastAPI application
CMD ["python", "main.py"]
