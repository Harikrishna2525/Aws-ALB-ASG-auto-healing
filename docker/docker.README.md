# Docker Image

This Docker image contains the application served by EC2 instances inside the Auto Scaling Group.

## Purpose
- Provides a consistent application runtime
- Ensures newly launched instances become application-ready automatically
- Used by EC2 User Data during instance bootstrapping

The container is intentionally simple to focus on infrastructure behavior rather than application logic.
