# Task: Deploying WordPress on AWS
In this task we need to create a wordpress application on ec2 instances that are created with auto scaling group. And create a rds mutli az mysql database. And a route53 domain and acm certificate on that domain.

## Prerequisites
* Terraform
* AWS CLI
* VS code

### Resources that are created with terraform in this task
* Provider (AWS)
* VPC
* 2 public subnets
* 2 private subnets
* Route tables
* Internet gateway
* Nat gateway
* Userdata
* Key pair
* Security groups
* Auto scaling group
* Application Load Balancer
* Listener
* Target group
* Launch template
* RDS
* route53
* ACM

## Objectives
* Creating the infrastructure using best practises with terraform
* Create VPC that expands multi availability zones for protecting the disasters
* Creating Instances in differents availability zones
* creating rds database in different availability zones
* Auto scaling group that create instances according to the traffic
* Load balancer that manages the requests
* Route53 domain
* Amazon Certificate Manager to insure that the request must server over https

## Working Environment
Use the following commands to initialize the working directory
```terraform init```

for preview use:
```terraform plan```

to implement the configuration
```terraform apply``` 