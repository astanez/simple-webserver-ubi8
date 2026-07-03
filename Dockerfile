# Use the official Red Hat UBI8 minimal Python image
FROM registry.access.redhat.com/ubi8/python-39:latest

# Set the working directory inside the container
WORKDIR /app

# Copy application files
COPY app.py .

# OpenShift uses arbitrary user IDs, so we ensure the group permissions match
RUN chown -R 1001:0 /app && \
    chmod -R g=u /app

# Expose the application port
EXPOSE 8080

# Switch to the non-root user
USER 1001

# Command to run the application
CMD ["python3", "app.py"]
