# 🚀 AWS Secure Static Website Hosting using Terraform

A secure and scalable static website hosting solution built on **Amazon S3, Amazon CloudFront, AWS Certificate Manager (ACM), and Terraform**.

This project demonstrates how to deploy a static website on AWS using Infrastructure as Code (IaC), configure secure content delivery, enable HTTPS, and monitor infrastructure performance.

## 🏗️ Architecture

![AWS Architecture](docs/architecture.png)

### Architecture Flow

1. A user requests the website through a web browser.
2. Amazon CloudFront receives the request.
3. CloudFront securely accesses the private S3 bucket using Origin Access Control (OAC).
4. Amazon S3 serves the static website files.
5. AWS Certificate Manager (ACM) provides the SSL/TLS certificate for HTTPS.
6. Amazon CloudWatch provides monitoring metrics for the CloudFront distribution.

## ☁️ AWS Services Used

| Service | Purpose |
|---|---|
| Amazon S3 | Stores static website files |
| Amazon CloudFront | Global content delivery |
| Origin Access Control (OAC) | Secures access between CloudFront and S3 |
| AWS Certificate Manager (ACM) | SSL/TLS certificate management |
| Amazon CloudWatch | Monitoring and metrics |
| AWS IAM | Access and permissions management |

## 🛠️ Technologies Used

- AWS
- Terraform
- Git
- GitHub
- Bash
- HTML

## ✨ Key Features

- Infrastructure provisioning using Terraform.
- Private Amazon S3 bucket configuration.
- CloudFront distribution for content delivery.
- Origin Access Control (OAC) for secure S3 access.
- HTTPS configuration using ACM.
- S3 Block Public Access security configuration.
- S3 bucket versioning and server-side encryption.
- CloudFront request and error metric verification.
- Infrastructure verification using AWS CLI and `curl`.

## 📁 Project Structure

```text
aws-secure-static-website/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── s3.tf
├── cloudfront.tf
├── acm.tf
├── iam.tf
├── website/
│   └── index.html
│
├── docs/
│   ├── architecture.png
│   └── screenshots/
│
└── README.md
```

*Note: Adjust the file names and folders to match your actual Terraform project.*

## ⚙️ Prerequisites

Before deploying this project, make sure you have:

- An AWS account.
- AWS CLI installed and configured.
- Terraform installed.
- Git installed.
- Basic knowledge of AWS services.

Configure AWS credentials:

```bash
aws configure
```

Verify your AWS identity:

```bash
aws sts get-caller-identity
```

## 🚀 Deployment Guide

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/aws-secure-static-website.git
```

```bash
cd aws-secure-static-website
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Validate Configuration

```bash
terraform validate
```

### Step 4: Review Infrastructure Changes

```bash
terraform plan
```

### Step 5: Deploy Infrastructure

```bash
terraform apply
```

Review the proposed changes and type `yes` when ready.

### Step 6: View Terraform Outputs

```bash
terraform output
```

Use the CloudFront domain output to access the deployed website:

```text
https://YOUR_CLOUDFRONT_DOMAIN
```

## 🔍 Verification

The following checks were performed during deployment:

### 1. CloudFront Distribution Status

```bash
aws cloudfront get-distribution \
  --id YOUR_DISTRIBUTION_ID
```

Verified that the distribution reached the `Deployed` status.

### 2. Website Response

```bash
curl -I https://YOUR_CLOUDFRONT_DOMAIN
```

Expected successful response:

```text
HTTP/1.1 200 OK
```

### 3. S3 Bucket Objects

```bash
aws s3 ls s3://YOUR_BUCKET_NAME --recursive
```

### 4. CloudFront Monitoring

CloudFront metrics can be inspected in CloudWatch under:

```text
CloudWatch → Metrics → CloudFront
```

Use the `us-east-1` region for CloudFront metrics.

Metrics explored:
- Requests
- 4xxErrorRate
- 5xxErrorRate
- CacheHitRate

## 🔐 Security Considerations

- Keep the S3 bucket private.
- Enable S3 Block Public Access.
- Use CloudFront Origin Access Control.
- Enable HTTPS for secure communication.
- Enable S3 server-side encryption.
- Apply least-privilege IAM permissions.
- Never upload AWS access keys or secrets to GitHub.

## 💰 Cost Considerations

AWS resources may incur charges depending on usage and account eligibility.

Important considerations:

- CloudFront data transfer and requests.
- S3 storage and requests.
- CloudWatch monitoring and alarms.
- ACM certificate eligibility and associated service requirements.

Always review AWS pricing before deploying resources.

## 🧹 Destroy Infrastructure

When you no longer need the deployment, review the destruction plan:

```bash
terraform plan -destroy
```

Then destroy the resources managed by Terraform:

```bash
terraform destroy
```

Review the proposed changes before confirming.

**Important:** Destroying the infrastructure will make the deployed website unavailable. Back up important files and documentation first.

## 📚 What I Learned

Through this project, I gained practical experience with:

- AWS static website hosting architecture.
- Infrastructure as Code using Terraform.
- Amazon S3 security and storage configuration.
- CloudFront distributions and Origin Access Control.
- HTTPS and SSL/TLS certificate configuration.
- AWS CLI commands and infrastructure verification.
- CloudWatch monitoring fundamentals.
- Troubleshooting AWS deployment issues.
- AWS cost and resource management.

## 🚧 Future Improvements

- Connect a custom domain using Amazon Route 53.
- Configure AWS WAF for additional web protection.
- Create CloudWatch alarms and a monitoring dashboard.
- Automate deployments using GitHub Actions CI/CD.
- Improve website content and performance.

## 👨‍💻 Author

**Sudip Paramanik**

AWS Cloud Engineer | B.Tech Computer Science & Engineering Student

- GitHub: https://github.com/sudipparamanik
- LinkedIn: https://www.linkedin.com/in/sudip-paramanik-1985b0420/

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Built with AWS + Terraform | Learning by Building**
