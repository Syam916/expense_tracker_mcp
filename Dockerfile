# Use the official uv image
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim

# Set the working directory
WORKDIR /app

# Enable bytecode compilation
ENV UV_COMPILE_BYTECODE=1

# Copy dependency files
COPY pyproject.toml uv.lock ./

# Install dependencies
RUN uv sync --frozen --no-install-project --no-dev

# Copy application code
COPY . .

# Create a data directory for the database
RUN mkdir -p /data && chmod 777 /data

# Expose port 8000
EXPOSE 8000

# Set environment variables
ENV PORT=8000
ENV DB_PATH=/data/expenses.db

# Run the app
CMD ["uv", "run", "python", "main.py"]
