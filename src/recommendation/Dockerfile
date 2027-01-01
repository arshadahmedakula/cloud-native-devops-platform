
# ==========================================
# Stage 1: Builder
# ==========================================

FROM python:3.12-slim AS builder

# Prevent Python from creating unnecessary files
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install system dependencies needed to build Python packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Create an isolated Python environment
RUN python -m venv /opt/venv

# Make the virtual environment available
ENV PATH="/opt/venv/bin:$PATH"

# Copy dependency list
COPY src/recommendation/requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Compatibility fix for OpenTelemetry bootstrap
RUN pip install --no-cache-dir "setuptools<81"

# Install additional OpenTelemetry instrumentation dependencies
RUN opentelemetry-bootstrap -a install


# ==========================================
# Stage 2: Runtime
# ==========================================

FROM python:3.12-slim AS runtime

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PATH="/opt/venv/bin:$PATH"

WORKDIR /app

# Copy Python environment from builder stage
COPY --from=builder /opt/venv /opt/venv

# Create a non-root user
RUN useradd --uid 10001 --create-home appuser

# Copy Recommendation service source code
COPY --chown=appuser:appuser src/recommendation/ .

# Switch to non-root user
USER appuser

# Application configuration
ENV OTEL_SERVICE_NAME=recommendation
ENV RECOMMENDATION_PORT=9001
ENV PRODUCT_CATALOG_ADDR=product-catalog:3550
ENV FLAGD_HOST=flagd
ENV FLAGD_PORT=8013
ENV OTEL_EXPORTER_OTLP_ENDPOINT=http://otel-collector:4317

# Document the application port
EXPOSE 9001

# Start Recommendation service
CMD ["python", "recommendation_server.py"]
