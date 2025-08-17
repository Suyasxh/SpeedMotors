# SpeedMotors Automobiles - Sales & Service Management Platform

A cloud-based platform for managing automobile sales and service operations with comprehensive test drive and service appointment scheduling capabilities.

## Project Overview

This platform digitally transforms car sales and service operations for SpeedMotors Automobiles with the following features:

- **Sales Management**: Lead tracking, test drive scheduling and cancellation, financing integration, and car delivery tracking
- **Service & Repair**: Digital job cards, technician scheduling, live repair tracking, appointment rescheduling, and quality checks
- **Spare Parts & Inventory**: Parts master data, stock monitoring, supplier integration, and reorder alerts
- **Customer Engagement**: Customer portal, mobile app, service booking, notifications, and feedback system
- **Analytics & Reporting**: Sales and service dashboards, predictive demand forecasting, and customer satisfaction analysis

## Recent Updates

- **Test Drive Management**: Added complete test drive lifecycle management including scheduling, rescheduling, and cancellation
- **Service Appointment Handling**: Enhanced service appointment system with improved UI and rescheduling capabilities
- **User Interface Improvements**: Modernized login and registration pages with responsive design
- **Dashboard Enhancements**: Unified dashboard for managing both test drives and service appointments

## Technology Stack

### Frontend
- **Web**: React.js with TypeScript deployed on AWS Amplify
- **Mobile**: Flutter

### Backend
- **API Services**: Node.js / Spring Boot deployed on AWS Elastic Beanstalk / EKS
- **Database**: MySQL on Amazon RDS
- **Authentication**: AWS Cognito
- **Notifications**: AWS SNS
- **Analytics**: AWS QuickSight
- **CI/CD**: AWS CodePipeline / GitHub Actions
- **Monitoring**: Amazon CloudWatch + Prometheus

### DevOps Toolchain
- **Source Control**: GitHub / GitLab
- **CI/CD**: Jenkins / GitHub Actions
- **Containerization**: Docker
- **Orchestration**: Kubernetes
- **Monitoring**: Prometheus, Grafana
- **Logging**: ELK Stack
- **Security**: SonarQube, OWASP ZAP

## Project Structure

```
├── frontend/
│   ├── web/           # React.js web application
│   └── mobile/        # Flutter mobile application
├── backend/
│   ├── api/           # API services
│   └── services/      # Microservices
├── database/          # Database scripts and migrations
├── infrastructure/
│   ├── docker/        # Docker configurations
│   └── kubernetes/    # Kubernetes manifests
└── docs/              # Project documentation
```

## Development Workflow

1. Plan backlog in Jira
2. Develop in GitHub (feature branches)
3. Build & Test via Jenkins
4. Package in Docker
5. Deploy via Kubernetes on AWS
6. Monitor with Prometheus & CloudWatch
7. Continuous feedback via sprint reviews

## Getting Started

### Prerequisites

- Node.js (v14+)
- Java (JDK 11+)
- Docker
- Kubernetes CLI (kubectl)
- AWS CLI

### Setup Instructions

1. Clone the repository
2. Set up the database using the scripts in the `database` directory
3. Start the backend services
4. Launch the frontend applications

## License

Proprietary - SpeedMotors Automobiles