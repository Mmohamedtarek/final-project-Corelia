# 🚀 Production-Ready Microservices Deployment on AWS

![Architecture Diagram](./assets/architecture.png)  

---

## 📌 Overview

This project demonstrates a **production-grade microservices architecture** deployed on AWS using:

- Dockerized Services
- Amazon ECS Fargate
- Application Load Balancer (ALB)
- Amazon RDS (PostgreSQL)
- Terraform (Infrastructure as Code)
- GitLab CI/CD Pipeline
- Trivy Security Scanning
- Amazon ECR (Container Registry)

The system is designed to be:

- **Scalable**
- **Secure**
- **Fully Automated**
- **Cost-Efficient**

---

## 🏗️ Architecture Explanation

The architecture follows a **layered and secure design**:

### 🔹 Entry Layer
- Users access the system via **HTTP/HTTPS**.
- Requests are routed through **Application Load Balancer (ALB)**.
- ALB handles:
  - Path-based routing:
    - `/` → Frontend
    - `/api` → API Service
    - `/auth` → Auth Service
  - Health checks
  - SSL termination

### 🔹 Compute Layer (ECS Fargate)
- All services run as **serverless containers** inside ECS:
  - Frontend Service
  - API Service
  - Auth Service

**Advantages:**
- No server management
- Auto-scaling ready
- Isolated containers

### 🔹 Data Layer
- **Amazon RDS (mysql)**
  - Runs in a private subnet
  - Not publicly accessible
  - Connected only to ECS services via Security Groups

### 🔹 Container Registry
- **Amazon ECR**
  - Stores Docker images for:
    - frontend
    - api
    - auth
  - Used during deployment

### 🔹 Infrastructure Layer
- **Terraform** provisions:
  - VPC
  - Subnets
  - ALB
  - ECS Cluster
  - RDS
- Remote state stored in **S3 Bucket** (with locking)

### 🔹 Monitoring & Logging
- **Amazon CloudWatch**
  - Container logs
  - ALB metrics

---

## 🔁 CI/CD Pipeline (GitLab)
The pipeline is fully automated and triggered on:

```bash
git push origin main
```

## 🔹 Pipeline Stages
### 1️⃣ Build Stage

Build Docker images:

```bash
docker build -t api:latest ./app/api
docker build -t auth:latest ./app/auth
docker build -t frontend:v1 ./frontend
```
### 2️⃣ Security Scan (Trivy)

Scan images for vulnerabilities:

```bash
trivy image --severity HIGH,CRITICAL api:latest
```

### 📊 Trivy Scan Results

API Scan
 Python (python-pkg)
===================
Total: 2 (HIGH: 2, CRITICAL: 0)

Auth Scan
 Python (python-pkg)
===================
Total: 2 (HIGH: 2, CRITICAL: 0)


Frontend Scan
 frontend:v1 (alpine 3.21.3)
===========================
Total: 20 (HIGH: 15, CRITICAL: 5)

### 3️⃣ Push to Amazon ECR

Authenticate with AWS and push images:

```bash
docker push $ECR_REGISTRY/api:latest
docker push $ECR_REGISTRY/auth:latest
docker push $ECR_REGISTRY/frontend:v1
```
### 4️⃣ Infrastructure Provisioning
```bash
terraform init
terraform apply -auto-approve
```
### 5️⃣ Deployment (ECS)

Force new deployment:

```bash
aws ecs update-service \
  --cluster $ECS_CLUSTER \
  --service $ECS_SERVICE \
  --force-new-deployment
```
## ⚙️ Implementation Details
### 🔸 Networking
- Custom VPC: 10.0.0.0/16
- Public Subnet: ALB
- Private Subnet: ECS Services, RDS
### 🔸 Security
- Security Groups:
- ALB → Public (80/443)
- ECS → Only from ALB
- RDS → Only from ECS
- IAM Roles:
- ECS Task Role
- ECS Execution Role
- No public DB access ✅
### 💰 Cost Optimization
- ✅ ECS Fargate (No EC2 costs)
- ✅ Minimal resource allocation for containers
- ✅ Single-AZ RDS (cost reduction)
- ✅ On-demand only
- ✅ Optional S3 lifecycle policies
- ✅ CloudWatch logs retention with expiration
### 📦 Project Structure
```bash
.
├── app/
│   ├── api/                                                                                                 
│   └── auth/                                                                                                
├── frontend/                                                                                                
└── terraform/                                                                                               
    ├── main.tf                                                                                              
    ├── provider.tf                                                                                          
    ├── outputs.tf                                                                                           
    ├── variables.tf                                                                                         
    ├── terraform.tfstate                                                                                    
    ├── terraform.tfstate.backup                                                                             
    └── modules/                                                                                             
        ├── alb/
        │   ├── main.tf
        │   ├── outputs.tf
        │   └── variables.tf
        ├── ecr/
        │   ├── main.tf
        │   └── outputs.tf
        ├── ecs/
        │   ├── main.tf
        │   └── variables.tf
        ├── iam/
        │   ├── main.tf
        │   └── outputs.tf
        ├── rds/
        │   ├── main.tf
        │   ├── outputs.tf
        │   └── variables.tf
        ├── security/
        │   ├── main.tf
        │   ├── outputs.tf
        │   └── variables.tf
        └── vpc/
            ├── main.tf
            ├── outputs.tf
            ├── route_tables.tf
            └── variables.tf
```
## 🚀 How to Run

### 1️⃣ Clone the repository:

```bash
git clone https://github.com/your-repo/project.git
cd project
```
### 2️⃣ Deploy Infrastructure:

```bash
cd terraform
terraform init
terraform apply -auto-approve
```
### 3️⃣ Trigger CI/CD:

```bash
git push origin main
```
## 📈 Key Features
- Fully automated CI/CD pipeline
- Infrastructure as Code (Terraform)
- Secure microservices architecture
- Integrated vulnerability scanning
- Production-ready deployment
- Scalable design
### 📌 Notes
- Ensure AWS credentials are configured.
- Ensure GitLab variables are set:
- AWS_ACCESS_KEY_ID
- AWS_SECRET_ACCESS_KEY
- ECR_REGISTRY
- ECS_CLUSTER
- ECS_SERVICE
## 👨‍💻 Author

Mohamed Tarek
DevOps Engineer