# AWS Week 2 Final Project — Complete Serverless + Container Infrastructure

## 🏗️ Architecture

📝 Step 6 — Create README
bashcat > README.md << 'EOF'
# AWS Week 2 Final Project — Complete Serverless + Container Infrastructure

## 🏗️ Architecture
Internet

↓

API Gateway → Lambda → DynamoDB

+

Docker Image → ECR → ECS (Fargate)

+

All infrastructure via CloudFormation!

## 📁 Project Structure
aws-week2-final-project/

├── cloudformation/

│   └── main.yaml          # Full infrastructure template

├── lambda/

│   └── lambda_function.py # Serverless API code

├── docker/

│   ├── Dockerfile         # Container config

│   └── index.html         # Web application

├── scripts/

│   └── deploy.sh          # Automated deployment

└── README.md

## 🚀 How to Deploy

### Prerequisites
- AWS CLI configured
- Docker installed
- EC2 instance running

### Deploy Everything
```bash
bash scripts/deploy.sh
```

### Test API
```bash
# Create note
curl -X POST YOUR_API_URL \
  -H "Content-Type: application/json" \
  -d '{"title": "Test", "content": "Hello!"}'

# Get all notes
curl YOUR_API_URL
```

### Cleanup
```bash
aws cloudformation delete-stack \
  --stack-name week2-final-stack \
  --region eu-north-1
```

## 🛠️ AWS Services Used
- CloudFormation (IaC)
- Lambda (Serverless compute)
- API Gateway (REST API)
- DynamoDB (NoSQL database)
- ECR (Container registry)
- ECS Fargate (Container orchestration)
- IAM (Security & permissions)
- VPC (Networking)

## 💡 Skills Demonstrated
CloudFormation | Lambda | API Gateway | DynamoDB |
Docker | ECR | ECS | IAM | Python | Shell Scripting |
Infrastructure as Code | Serverless Architecture
