# User Data Scripts

These scripts run automatically when a new EC2 instance is launched by the Auto Scaling Group.

## Responsibilities
- Install required system packages
- Start Docker service
- Run the application container automatically

This enables true auto-healing without manual SSH access.
