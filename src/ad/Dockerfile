
# ==========================================
# Stage 1: Build the Java application
# ==========================================

FROM gradle:8.9-jdk21 AS builder

# Set working directory
WORKDIR /workspace

# Copy Ad Service source and Gradle files
COPY src/ad/ ./src/ad/

# Copy shared Protocol Buffer files
COPY pb/ ./pb/

# Move into Ad Service directory
WORKDIR /workspace/src/ad

# Make Gradle wrapper executable
RUN chmod +x ./gradlew

# Build and package the application
RUN ./gradlew --no-daemon installDist


# ==========================================
# Stage 2: Run the Java application
# ==========================================

FROM eclipse-temurin:21-jre

# Set working directory
WORKDIR /app

# Copy packaged application from builder stage
COPY --from=builder \
    /workspace/src/ad/build/install/opentelemetry-demo-ad/ \
    /app/

# Configure application environment
ENV AD_PORT=9099
ENV FEATURE_FLAG_GRPC_SERVICE_ADDR=featureflagservice:50053

# Document application port
EXPOSE 9099

# Start Ad Service
CMD ["/app/bin/Ad"]
