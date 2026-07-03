# 1. Use the official Red Hat UBI8 Python image
FROM registry.access.redhat.com/ubi8/python-39:latest

# 2. Temporarily switch to root to set up files and permissions
USER 0

# 3. Set the working directory
WORKDIR /app

# 4. Copy application files
COPY app.py .

# 5. Set correct ownership and permissions for OpenShift
RUN chown -R 1001:0 /app && \
    chmod -R g=u /app

# 6. Expose the application port
EXPOSE 8080

# 7. Switch BACK to the non-root user for security
USER 1001

# 8. Command to run the application
CMD ["python3", "app.py"]