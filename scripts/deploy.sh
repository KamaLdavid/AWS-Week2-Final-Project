#!/usr/bin/env bash

echo "Starting the week 2 project"

REGION="eu-north-1"
STACK_NAME="week2-final-stack"
ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" --output text)
ECR_REPO="week-2webapp"

echo "Deploy Cloud formation stack"

aws cloudformation create-stack --stack-name $STACK_NAME --template-body file://cloudformation/main.yaml --capabilities CAPABILITY_NAMED_IAM --region $REGION

echo "Wating for cloud formation stack is creating"

aws cloudformation wait stack-create-complete --stack-name $STACK_NAME --region $REGION

echo "Stack created"

# Get the api 
#
API_URL=$(aws cloudformation describe-stacks --stack-name $STACK_NAME --region $REGION --query "Stacks[0].Outputs[?OutputKey=='ApiUrl'].OutputValue" --output text)

echo "API_URL= $API_URL"

# CREATE A ECR REPOSITIRY
echo "Creating a ecr repo"

aws ecr create-repository --repository-name $ECR_REPO --region $REGION 2>/dev/null || echo "ECR repo already exists"

# build and push docker image

echo "Building a docker image"
cd docker
docker build -t $ECR_REPO:latest .

echo "Logging in to the ecr"

aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com

echo "Tagging the image"

docker tag $ECR_REPO:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$ECR_REPO:latest

echo "Pushing to ecr"

docker push  $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$ECR_REPO:latest

cd ..

echo ""
echo "========================================"
echo "🎉 WEEK 2 FINAL PROJECT DEPLOYED!"
echo "========================================"
echo "🌐 API URL: $API_URL"
echo "🐳 ECR Image: $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$ECR_REPO:latest"
echo "========================================"
echo ""
echo "Test your API:"
echo "curl -X POST $API_URL -H 'Content-Type: application/json' -d '{\"title\": \"Test\", \"content\": \"Hello!\"}'"
echo "curl $API_URL"
