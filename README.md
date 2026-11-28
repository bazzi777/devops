
# DevOps Mastery Challenge

## Project Overview
An end-to-end DevOps project demonstrating application development, containerization, CI/CD automation, Infrastructure as Code, and application monitoring.

## Technologies Used
- Python & Flask
- Git & GitHub
- Docker & Docker Compose
- Jenkins CI/CD
- Terraform
- AWS EC2
- Prometheus
- Grafana

## Application Features
- `/` - Home page
- `/health` - Application health check
- `/about` - Application information
- `/metrics` - Prometheus monitoring metrics

## CI/CD Pipeline
Jenkins automates:
1. Source code checkout from GitHub
2. Application testing
3. Docker image build
4. Flask application deployment

## Infrastructure as Code
Terraform is used to manage AWS infrastructure resources, including a security group.

## Monitoring
Prometheus collects Flask application metrics.

Grafana dashboard includes:
- Application Health Status
- HTTP Request Count
- HTTP Request Rate
- Average Response Time

## Application Ports
| Service | Port |
|---|---|
| Flask Application | 5000 |
| Flask Docker Compose | 5001 |
| Jenkins-deployed Flask | 5002 |
| Jenkins | 8080 |
| Prometheus | 9090 |
| Grafana | 3000 |

## Project Status
Application deployment and monitoring verified successfully.

## Author
Basil Varghese

