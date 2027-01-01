
# ==========================================
# Stage 1: Build the Go application
# ==========================================

FROM golang:1.24 AS builder

# Set working directory
WORKDIR /app

# Copy Go dependency files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy application source code
COPY . .

# Compile Go application for Linux
RUN CGO_ENABLED=0 GOOS=linux go build -o product-catalog .


# ==========================================
# Stage 2: Run the application
# ==========================================

FROM alpine:3.21

# Set working directory
WORKDIR /app

# Copy compiled binary from builder stage
COPY --from=builder /app/product-catalog .

# Copy product data directory
COPY --from=builder /app/products ./products

# Document application port (verify actual port)
EXPOSE 8088

ENV PRODUCT_CATALOG_PORT=8088

# Start the application
CMD ["./product-catalog"]
