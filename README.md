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

🔹 Pipeline Stages
1️⃣ Build Stage

Build Docker images:

docker build -t api:latest ./app/api
docker build -t auth:latest ./app/auth
docker build -t frontend:v1 ./frontend
2️⃣ Security Scan (Trivy)

Scan images for vulnerabilities:

trivy image --severity HIGH,CRITICAL api:latest

📊 Trivy Scan Results

API Scan
<< Python (python-pkg)
===================
Total: 2 (HIGH: 2, CRITICAL: 0)

┌──────────────────┬────────────────┬──────────┬──────────┬───────────────────┬───────────────┬────────────────────────────────────────────────┐
│     Library      │ Vulnerability  │ Severity │  Status  │ Installed Version │ Fixed Version │                     Title                      │
├──────────────────┼────────────────┼──────────┼──────────┼───────────────────┼───────────────┼────────────────────────────────────────────────┤
│ ecdsa (METADATA) │ CVE-2024-23342 │ HIGH     │ affected │ 0.19.1            │               │ python-ecdsa: vulnerable to the Minerva attack │
│                  │                │          │          │                   │               │ https://avd.aquasec.com/nvd/cve-2024-23342     │
│                  │                │          │          │                   ├───────────────┤                                                │
│                  │                │          │          │                   │               │                                                │
│                  │                │          │          │                   │               │                                                │
└──────────────────┴────────────────┴──────────┴──────────┴───────────────────┴───────────────┴────────────────────────────────────────────────┘ >>
Auth Scan
<< Python (python-pkg)
===================
Total: 2 (HIGH: 2, CRITICAL: 0)

┌──────────────────┬────────────────┬──────────┬──────────┬───────────────────┬───────────────┬────────────────────────────────────────────────┐
│     Library      │ Vulnerability  │ Severity │  Status  │ Installed Version │ Fixed Version │                     Title                      │
├──────────────────┼────────────────┼──────────┼──────────┼───────────────────┼───────────────┼────────────────────────────────────────────────┤
│ ecdsa (METADATA) │ CVE-2024-23342 │ HIGH     │ affected │ 0.19.1            │               │ python-ecdsa: vulnerable to the Minerva attack │
│                  │                │          │          │                   │               │ https://avd.aquasec.com/nvd/cve-2024-23342     │
│                  │                │          │          │                   ├───────────────┤                                                │
│                  │                │          │          │                   │               │                                                │
│                  │                │          │          │                   │               │                                                │
└──────────────────┴────────────────┴──────────┴──────────┴───────────────────┴───────────────┴────────────────────────────────────────────────┘ >>
Frontend Scan
<< frontend:v1 (alpine 3.21.3)
===========================
Total: 20 (HIGH: 15, CRITICAL: 5)

┌────────────┬────────────────┬──────────┬────────┬───────────────────┬───────────────┬──────────────────────────────────────────────────────────────┐
│  Library   │ Vulnerability  │ Severity │ Status │ Installed Version │ Fixed Version │                            Title                             │
├────────────┼────────────────┼──────────┼────────┼───────────────────┼───────────────┼──────────────────────────────────────────────────────────────┤
│ libcrypto3 │ CVE-2025-15467 │ CRITICAL │ fixed  │ 3.3.3-r0          │ 3.3.6-r0      │ openssl: OpenSSL: Remote code execution or Denial of Service │
│            │                │          │        │                   │               │ via oversized Initialization...                              │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-15467                   │
│            ├────────────────┼──────────┤        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-69419 │ HIGH     │        │                   │               │ openssl: OpenSSL: Arbitrary code execution due to            │
│            │                │          │        │                   │               │ out-of-bounds write in PKCS#12 processing...                 │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-69419                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-69421 │          │        │                   │               │ openssl: OpenSSL: Denial of Service via malformed PKCS#12    │
│            │                │          │        │                   │               │ file processing                                              │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-69421                   │
├────────────┼────────────────┼──────────┤        ├───────────────────┼───────────────┼──────────────────────────────────────────────────────────────┤
│ libexpat   │ CVE-2026-32767 │ CRITICAL │        │ 2.7.0-r0          │ 2.7.5-r0      │ SiYuan: Authorization Bypass Allows Arbitrary SQL Execution  │
│            │                │          │        │                   │               │ via Search API                                               │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-32767                   │
│            ├────────────────┼──────────┤        │                   ├───────────────┼──────────────────────────────────────────────────────────────┤
│            │ CVE-2026-25210 │ HIGH     │        │                   │ 2.7.4-r0      │ libexpat: libexpat: Information disclosure and data          │
│            │                │          │        │                   │               │ integrity issues due to integer overflow...                  │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-25210                   │
├────────────┼────────────────┤          │        ├───────────────────┼───────────────┼──────────────────────────────────────────────────────────────┤
│ libpng     │ CVE-2025-64720 │          │        │ 1.6.47-r0         │ 1.6.53-r0     │ libpng: LIBPNG buffer overflow                               │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-64720                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-65018 │          │        │                   │               │ libpng: LIBPNG heap buffer overflow                          │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-65018                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-66293 │          │        │                   │               │ libpng: LIBPNG out-of-bounds read in                         │
│            │                │          │        │                   │               │ png_image_read_composite                                     │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-66293                   │
│            ├────────────────┤          │        │                   ├───────────────┼──────────────────────────────────────────────────────────────┤
│            │ CVE-2026-22695 │          │        │                   │ 1.6.54-r0     │ libpng: libpng: Denial of service and information disclosure │
│            │                │          │        │                   │               │ via heap buffer over-read...                                 │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-22695                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2026-22801 │          │        │                   │               │ libpng: libpng: Information disclosure and denial of service │
│            │                │          │        │                   │               │ via integer truncation in...                                 │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-22801                   │
│            ├────────────────┤          │        │                   ├───────────────┼──────────────────────────────────────────────────────────────┤
│            │ CVE-2026-25646 │          │        │                   │ 1.6.55-r0     │ libpng: LIBPNG has a heap buffer overflow in                 │
│            │                │          │        │                   │               │ png_set_quantize                                             │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2026-25646                   │
├────────────┼────────────────┼──────────┤        ├───────────────────┼───────────────┼──────────────────────────────────────────────────────────────┤
│ libssl3    │ CVE-2025-15467 │ CRITICAL │        │ 3.3.3-r0          │ 3.3.6-r0      │ openssl: OpenSSL: Remote code execution or Denial of Service │
│            │                │          │        │                   │               │ via oversized Initialization...                              │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-15467                   │
│            ├────────────────┼──────────┤        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-69419 │ HIGH     │        │                   │               │ openssl: OpenSSL: Arbitrary code execution due to            │
│            │                │          │        │                   │               │ out-of-bounds write in PKCS#12 processing...                 │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-69419                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-69421 │          │        │                   │               │ openssl: OpenSSL: Denial of Service via malformed PKCS#12    │
│            │                │          │        │                   │               │ file processing                                              │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-69421                   │
├────────────┼────────────────┼──────────┤        ├───────────────────┼───────────────┼──────────────────────────────────────────────────────────────┤
│ libxml2    │ CVE-2025-49794 │ CRITICAL │        │ 2.13.4-r5         │ 2.13.9-r0     │ libxml: Heap use after free (UAF) leads to Denial of service │
│            │                │          │        │                   │               │ (DoS)...                                                     │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-49794                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-49796 │          │        │                   │               │ libxml: Type confusion leads to Denial of service (DoS)      │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-49796                   │
│            ├────────────────┼──────────┤        │                   ├───────────────┼──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-32414 │ HIGH     │        │                   │ 2.13.4-r6     │ libxml2: Out-of-Bounds Read in libxml2                       │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-32414                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-32415 │          │        │                   │               │ libxml2: Out-of-bounds Read in xmlSchemaIDCFillNodeTables    │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-32415                   │
│            ├────────────────┤          │        │                   ├───────────────┼──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-49795 │          │        │                   │ 2.13.9-r0     │ libxml: Null pointer dereference leads to Denial of service  │
│            │                │          │        │                   │               │ (DoS)                                                        │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-49795                   │
│            ├────────────────┤          │        │                   │               ├──────────────────────────────────────────────────────────────┤
│            │ CVE-2025-6021  │          │        │                   │               │ libxml2: Integer Overflow in xmlBuildQName() Leads to Stack  │
│            │                │          │        │                   │               │ Buffer Overflow in libxml2...                                │
│            │                │          │        │                   │               │ https://avd.aquasec.com/nvd/cve-2025-6021                    │
└────────────┴────────────────┴──────────┴────────┴───────────────────┴───────────────┴──────────────────────────────────────────────────────────────┘ >>
3️⃣ Push to Amazon ECR

Authenticate with AWS and push images:

docker push $ECR_REGISTRY/api:latest
docker push $ECR_REGISTRY/auth:latest
docker push $ECR_REGISTRY/frontend:v1
4️⃣ Infrastructure Provisioning
terraform init
terraform apply -auto-approve
5️⃣ Deployment (ECS)

Force new deployment:

aws ecs update-service \
  --cluster $ECS_CLUSTER \
  --service $ECS_SERVICE \
  --force-new-deployment
⚙️ Implementation Details
🔸 Networking
Custom VPC: 10.0.0.0/16
Public Subnet: ALB
Private Subnet: ECS Services, RDS
🔸 Security
Security Groups:
ALB → Public (80/443)
ECS → Only from ALB
RDS → Only from ECS
IAM Roles:
ECS Task Role
ECS Execution Role
No public DB access ✅
💰 Cost Optimization
✅ ECS Fargate (No EC2 costs)
✅ Minimal resource allocation for containers
✅ Single-AZ RDS (cost reduction)
✅ On-demand only
✅ Optional S3 lifecycle policies
✅ CloudWatch logs retention with expiration
📦 Project Structure
.
├── app/
│   ├── api/
│   ├── auth/
├── frontend/
└── terraform/
    ├── main.tf
    ├── modules
    |    ├── alb
    |    |    ├── main.tf
    |    |    ├── outputs.tf
    |    |    └── variables.tf
    |    ├── ecr
    |    |    ├── main.tf
    |    |    └── outputs.tf
    |    |
    |    ├── ecs
    |    │    ├── main.tf
    |    │    └── variables.tf
    |    ├── iam
    |    │    ├── main.tf
    |    │    └── outputs.tf
    |    ├── rds
    |    │    ├── main.tf
    |    │    ├── outputs.tf
    |    │    └── variables.tf
    |    ├── security
    |    │    ├── main.tf
    |    │    ├── outputs.tf
    |    │    └── variables.tf
    |    └── vpc
    |         ├── main.tf
    |         ├── outputs.tf
    |         ├── route_tables.tf
    |         └── variables.tf
    ├── outputs.tf
    ├── provider.tf
    ├── terraform.tfstate
    ├── terraform.tfstate.backup
    └── variables.tf
🚀 How to Run

1️⃣ Clone the repository:

git clone https://github.com/your-repo/project.git
cd project

2️⃣ Deploy Infrastructure:

cd terraform
terraform init
terraform apply -auto-approve

3️⃣ Trigger CI/CD:

git push origin main
📈 Key Features
Fully automated CI/CD pipeline
Infrastructure as Code (Terraform)
Secure microservices architecture
Integrated vulnerability scanning
Production-ready deployment
Scalable design
📌 Notes
Ensure AWS credentials are configured.
Ensure GitLab variables are set:
AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY
ECR_REGISTRY
ECS_CLUSTER
ECS_SERVICE
👨‍💻 Author

Mohamed Tarek
DevOps Engineer