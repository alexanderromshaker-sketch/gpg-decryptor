FROM debian:latest

# Install gnupg
RUN apt-get update && \
    apt-get install -y gnupg && \
    rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /app

# Copy entrypoint script
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Set entrypoint
ENTRYPOINT ["/app/entrypoint.sh"]