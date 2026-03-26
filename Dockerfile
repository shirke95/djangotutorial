# =========================
# 🏗️ BUILD STAGE
# =========================
FROM python:3.12-slim AS builder

# Install build dependencies (only for compiling)
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python dependencies into a separate location
COPY requirements.txt .
RUN pip install --upgrade pip \
    && pip install --user --no-cache-dir -r requirements.txt

# =========================
# 🚀 FINAL STAGE
# =========================
FROM python:3.12-slim

# Environment settings
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PATH="/home/django/.local/bin:$PATH"

# Create non-root user
RUN addgroup --system django && adduser --system --ingroup django django

WORKDIR /app

# Copy installed Python packages from builder
COPY --from=builder /root/.local /home/django/.local

# Copy project code
COPY . .

# Fix permissions
RUN chown -R django:django /app

# Switch to non-root user
USER django

# Expose app port
EXPOSE 8000

# Start Django via Gunicorn (ASGI)
CMD ["gunicorn", "config.asgi:application", "-k", "uvicorn.workers.UvicornWorker", "--bind", "0.0.0.0:8000"]