# Speed Motors Automobiles - Kubernetes Deployment

This directory contains Kubernetes configuration files for deploying the Speed Motors Automobiles application in a Kubernetes cluster.

## Components

1. **API Server Deployment** (`deployment.yaml`)
   - Deploys the backend API server with 3 replicas
   - Configures resource limits and health checks
   - Creates a LoadBalancer service to expose the API

2. **MySQL Database** (`mysql.yaml`)
   - Deploys a stateful MySQL database
   - Configures persistent storage
   - Creates a headless service for database access

3. **Frontend Applications** (`frontend.yaml`)
   - Deploys the web application (React.js)
   - Deploys the mobile API gateway for the mobile app (Flutter)
   - Configures resource limits and health checks
   - Creates LoadBalancer services to expose the web application

4. **Service & Repair Management** (`service-repair.yaml`)
   - Deploys the service and repair management system
   - Handles job cards, technician scheduling, and repair tracking
   - Creates ClusterIP service for internal communication

5. **Inventory Management** (`inventory.yaml`)
   - Deploys the inventory management system
   - Handles spare parts inventory, supplier integration, and stock monitoring
   - Creates ClusterIP service for internal communication

6. **Customer Engagement** (`customer-engagement.yaml`)
   - Deploys the customer portal and mobile app backend
   - Deploys the notifications service for SMS, email, and push notifications
   - Creates services for internal and external communication

7. **Analytics & Reporting** (`analytics.yaml`)
   - Deploys the analytics engine for data processing
   - Deploys the dashboard application for visualizing metrics
   - Creates services for internal and external communication

8. **Secrets Management** (`secrets.yaml`)
   - Stores sensitive configuration like database credentials and API keys
   - Base64 encoded for security

9. **Monitoring Stack** (`monitoring.yaml`)
   - Deploys Prometheus for metrics collection
   - Deploys Grafana for visualization
   - Configures service discovery for automatic monitoring

## Deployment Instructions

### Prerequisites

- Kubernetes cluster (local or cloud-based)
- kubectl CLI tool installed and configured
- Docker registry access (for storing container images)

### Deployment Steps

1. **Create Namespace**

```bash
kubectl create namespace speedmotors
kubectl config set-context --current --namespace=speedmotors
```

2. **Apply Secrets**

```bash
# Update secrets.yaml with actual values before applying
kubectl apply -f secrets.yaml
```

3. **Deploy Database**

```bash
kubectl apply -f mysql.yaml
# Wait for the database to be ready
kubectl wait --for=condition=ready pod -l app=mysql --timeout=300s
```

4. **Deploy Backend Services**

```bash
kubectl apply -f deployment.yaml
kubectl apply -f service-repair.yaml
kubectl apply -f inventory.yaml
kubectl apply -f customer-engagement.yaml
kubectl apply -f analytics.yaml
```

5. **Deploy Frontend Applications**

```bash
kubectl apply -f frontend.yaml
```

6. **Deploy Monitoring Stack**

```bash
kubectl apply -f monitoring.yaml
```

7. **Verify Deployment**

```bash
kubectl get pods
kubectl get services
```

## Accessing the Application

- Web Application: Access via the LoadBalancer IP of the `speedmotors-web-service`
- Admin Dashboard: Access via the LoadBalancer IP of the `speedmotors-dashboard-service`
- Customer Portal: Access via the LoadBalancer IP of the `speedmotors-customer-portal-service`
- Monitoring Dashboard: Access via the LoadBalancer IP of the `grafana-service`

## Scaling the Application

To scale any component of the application, use the following command:

```bash
kubectl scale deployment <deployment-name> --replicas=<number-of-replicas>
```

Example:

```bash
kubectl scale deployment speedmotors-api --replicas=5
```