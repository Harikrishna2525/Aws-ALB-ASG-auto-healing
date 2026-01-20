# Auto-Healing Cloud Infrastructure using ALB & ASG

## Problem Statement
A single EC2-based deployment introduces a single point of failure.  
If an instance crashes, a deployment fails, or the application becomes unhealthy, users experience downtime.

This project demonstrates how to design a **fault-tolerant, auto-healing cloud infrastructure** that maintains availability without manual intervention.

---

## High-Level Architecture

![Auto-Healing Architecture](docs/architecture.png)

- Custom VPC with controlled networking
- Two public subnets across multiple Availability Zones
- Application Load Balancer for traffic distribution
- Target Group with health checks
- Auto Scaling Group for self-healing
- EC2 instances running a containerized application

---

## Architecture Behavior
- ALB routes traffic only to **healthy targets**
- Target Group continuously checks application health
- If an instance becomes unhealthy, traffic is stopped
- Auto Scaling Group replaces failed instances automatically
- New instances bootstrap the application using User Data

Users should not experience downtime during instance failure.

---

## Failure Scenarios Tested
The following failure scenarios were **manually tested**:

- EC2 instance termination → ASG launched a new instance automatically
- Docker container stopped → Target Group marked instance unhealthy
- Unhealthy instance removed from traffic by ALB
- Replacement instance launched using Launch Template

---

## Auto-Healing Flow
1. Application health check fails
2. Target Group marks instance unhealthy
3. ALB stops routing traffic to that instance
4. ASG detects capacity mismatch
5. New EC2 instance is launched
6. User Data installs Docker and starts the container automatically
7. Instance becomes healthy and receives traffic

---

## Cost Awareness
This project was designed and tested using AWS Free Tier–eligible resources (t3.micro).
All infrastructure components were terminated immediately after validation.

---

## What This Project Demonstrates
- Cloud networking fundamentals
- Load balancing and health checks
- Auto Scaling and self-healing systems
- Failure-oriented infrastructure design
- Production-style deployment thinking
