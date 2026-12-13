FROM python:3.11-slim

# Establish a working folder
WORKDIR /app

# Establish dependencies
RUN python -m pip install --no-cache-dir Flask==3.1.2 gunicorn==23.0.0

# Copy source files last because they change the most
COPY service ./service

# Become non-root user
RUN useradd -m -r service && \
    chown -R service:service /app
USER service

# Run the service on port 8000
ENV PORT=8000
EXPOSE $PORT
CMD ["gunicorn", "service:app", "--bind", "0.0.0.0:8000"]
