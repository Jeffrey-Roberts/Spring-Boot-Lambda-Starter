# spring-boot-lambda
The spring-boot-lambda project, created with [`aws-serverless-java-container`](https://github.com/aws/serverless-java-container).

The starter project defines a simple `/ping` resource that can accept `GET` requests with its tests.

## Pre-requisites
* [AWS CLI](https://aws.amazon.com/cli/)
* [Terraform](https://www.terraform.io/)
* [Maven](https://maven.apache.org/)

## Building the project
Build the project using Maven:
```bash
$ mvn clean package
```

This will create a deployment package at `target/spring-boot-lambda-1.0-SNAPSHOT-lambda-package.zip`.

## Deploying to AWS
The project includes Terraform configuration files in the `terraform/` directory for deploying to AWS Lambda.

1. Navigate to the terraform directory:
```bash
$ cd terraform
```

2. Initialize Terraform:
```bash
$ terraform init
```

3. Review the deployment plan:
```bash
$ terraform plan
```

4. Apply the configuration:
```bash
$ terraform apply
```

Once deployment is completed, you can invoke the Lambda function with the following JSON event body:

```json
{
  "httpMethod": "GET",
  "path": "/ping",
  "requestContext": {
    "identity": {}
  }
}
```
