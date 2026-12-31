# SAA-C03: Architecture and Operations

## Monitoring

### CloudWatch

- CloudWatch is the main tool for anything alarm related.
- Not everything go through CloudWatch but AWS standard should be watched by AWS config.
- For EC2, basic monitoring publishes most default instance metrics every five minutes; detailed monitoring publishes them every minute. Status-check metrics are available every minute with basic monitoring too.

### Application Monitoring with CloudWatch Logs

- CloudWatch logs is the place for application logs. EC2, On-Premises, Lambda, RDS and CloudTrail all integrate with this service.
- SQL query on logs goes to CloudWatch Logs Insights.
- CloudWatch Logs subscriptions can stream matching log events to services such as Kinesis Data Streams, Data Firehose, or Lambda for downstream processing.

### Visualizing Data and Monitoring at Scale

- Amazon Managed Grafana provides managed dashboards and visualization. Select it when Grafana-compatible dashboards fit the monitoring requirements; it is not limited to container or IoT metrics.
- Monitoring container metrics at scale? The amazon managed service for Prometheus. Leverage this service for any Kubernetes-based metrics monitoring at scale. It can be amazon EKS cluster or self-managed cluster.
- Grafan and Prometheus both are AWS managed service. AWS handles scaling and high availability for the user.

## High Availability and Scaling

### High Availability

- Compare availability options against the workload's recovery objectives, failure modes, and cost requirements.
- Appropriate situation for horizontal and vertical scaling.
- Consider cost effectiveness.
- Managed AWS databases can reduce operational work, but migration effort and service constraints still need to be assessed.

### Auto Scaling

- Auto Scaling group is only for EC2. Other services might have built-in option. But they aren't included in Auto Scaling Groups.
- Match scaling policy to the workload. Predictive scaling can help when demand patterns are predictable; reactive policies respond to current metrics.
- Bake AMIs to reduce build times. To avoid long provisioning times by putting everything in an AMI. This is better than using user data, whenever possible.
- For higher availability, configure an Auto Scaling group to use subnets in multiple Availability Zones when the application and Region support it.
- Steady state groups allow to create a situation where the failure of a legacy codebase or resource that can not be scaled can automatically recover from failure.
- An Elastic Load Balancer is optional for an Auto Scaling group. If the group uses a load balancer, configure its health checks when the group should replace instances the load balancer reports as unhealthy.

#### Database Scaling

- RDS has the most database scaling options.
- Horizontal scaling is usually preferred over vertical, can be reached by deploying read replica.
- Choose DynamoDB provisioned capacity with auto scaling for workloads where capacity can be managed against expected demand; on-demand capacity can suit less predictable traffic. Consider access patterns and cost before choosing.

## Decoupling Workflows

### Amazon SQS

- Amazon SQS Standard queues provide at-least-once delivery, so consumers must tolerate occasional duplicate messages. A short visibility timeout or failing to delete a processed message can also cause redelivery.
- Queues aren't bi-directional. If there is need to return communication to the instance that sent message, then there is need a second queue.
- Understanding the default values in SQS settings.
- Messages stored in SQS only persist up to 14 days.
- If message ordering is important then select SQS FIFO over the Standard.

#### Amazon SNS and API Gateway

- Email, text or any type of push-based notification that goes with  SNS service.
- CloudWatch alarm is a good option for SNS.
- Amazon API Gateway is a secure front door to external communication coming into the environment.

#### AWS Batch

- AWS Batch is designed to queue and schedule batch jobs across managed compute resources. It can run jobs longer than Lambda's maximum runtime, but job duration alone does not determine whether Batch is the right choice.

#### Amazon MQ

- If there is require for managed broker service. Use case will be Amazon MQ.
- Rabbit MQ and Active MQ these two technologies goes with amazon MQ.
- Message protocols like JMS, AMQP 0-9-1, AMQP 1.0, MQTT, OpenWire or STOMP also goes with amazon MQ. SNS and SQS can not handle these message protocols.

#### AWS Step Functions

- Serverless orchestration service will involve AWS Step Functions.
- Whenever solutions requires different states or logic during workflows like condition checks, failure catches or specially wait periods then the use case will be AWS Step Functions.

#### Amazon AppFlow

- For architectures requiring simplified data ingestion from external SaaS applications into AWS, this is where amazon AppFlow comes in.
- Amazon AppFlow can be Bi-directional in some use cases. Data can be ingested in or out of AWS services depending on the configurations.

## Serverless Architecture

### AWS Lambda

- Talking about credentials and lambda, ensure to attaching role to the function.
- S3, Kinesis, EventBridge (CloudWatch Events) are commonly can trigger a lambda function.
- Can be allocated with max 10GB RAM and 15 minutes of runtime.
- EventBridge can match supported service events directly or AWS API activity delivered through CloudTrail. CloudTrail-based rules depend on event type and logging configuration; they do not automatically capture every API call.

### Container and Images

- Container management solution that runs in AWS and on-premise consider amazon EKS or EKS Anywhere.
- Fargate can't work alone. In order to use fargate there must be use of ECS or EKS. Fargate is not a service by itself.
- Containers can package many kinds of workloads. Choose ECS, EKS, Fargate, or EC2 based on the workload's orchestration, operating-system, scaling, and control requirements.
- Container starts with a Dockerfile, build an image, upload it to a repo, and then run it on a host.
- Amazon ECR is the AWS-managed image registry. When AWS service needed for image storage or image vulnerability scanning.

### Amazon Aurora Serverless

- It is a on-demand or auto scaling database.
- Good for variable traffic or unknown workloads.
- Capacity planning for a new application with a database or development environment or a existing one. Use case will be Amazon Aurora Serverless.

### AWS X-Ray

- Used to gain application insights using requests and responses of services and functions at different point in a application flow.
- Traces and downstream response times are use case of AWS X-Ray.
- AWS X-Ray natively integrates with AWS Lambda or Amazon API Gateway insights and help understanding deeper insights of the workload requests and responses.

### AWS AppSync

- It is a AWS managed GraphQL interface for any frontend application or developer.

## Automation

### CloudFormation

- CloudFormation is an infrastructure as code (IaC) service that allows you to define and manage AWS resources and infrastructure using templates written in JSON or YAML format.
- CloudFormation enables to automate the creation, modification, and deletion of AWS infrastructure in a repeatable and consistent manner.
- Mapping and Parameter Store are useful to help make templates more flexible. Hardcoded IDs (e.g., AMI or Snapshot ID) are a source of breakage.

### Elastic Beanstalk

- Elastic Beanstalk is a Platform as a Service (PaaS) that simplifies the deployment and management of applications. It abstracts the underlying infrastructure and handles the provisioning and configuration of resources automatically.

### Systems Manager

- Automation documents are the primary use case of configure the inside of EC2 instances.

## Migration

### Migrating Data with AWS Snow Family

- Snowballs are perfect for moving many terabytes of data. Best use case of Snowball, where internet connection is slow also it is more secure.

### Storage Gateway

- Hybrid solution or on-premise storage will involve Storage Gateway.
- Out of space in local-network attached storgae, File Gateway will be perfect solution for that.
- Basically it's a VM which runs locally on-premises.

### DataSync and Transfer Family

- DataSync is a agent-based solution that excels at one-time migrations of file shares into AWS.
- EFS and FSx are both viable locations for DataSync to transfer content into.
- Transfer Family allows to use legacy file transfer protocols to give older applications the ability to read and write from S3.

### Migration Hub

- Migration Hub is a organizational tool which allows to organize all steps. Needs other tools to complete the migration though.
- Database Migration Service is go-to tool for any sort of database migration. It works for on-premise to cloud, or moving data between different RDS databases.
- Server Migration Service is a tool to migrate VMs data center to AWS.

### Application Discovery Service

- Quickly migrate entire application to the AWS.
- Agentless discovery can be used via OVA file deployment to vSphere.
- Agent-based discovery collects detailed information of VMs on both Linux and Windows OS.

### Application Migration Service (MGN)

- Automated lift-and-shift service for migrating infrastructure to AWS.
- Replicates source servers (e.g., VM, Physical, or Azure VM) into AWS for non-disruptive cutovers.
- Recover Time Objectives (RTO) is minutes, Recovery Point Objective (RPO) is sub-second.

## Front-End and Mobile

### AWS Amplify

- Tools for simplified front-end web and mobile development.
- Fullstack application hosted on AWS.
- Enable developers to focus on coding not the infrastructure.
- Supports frameworks like React, Angular, Vue; also static site generator Gatsby and Hugo.
- Amplify can build and host supported web applications, including some server-side-rendered frameworks. S3 can host generated static files, but it does not build applications or execute server-side code.

### Device Farm

- AWS Device Farm provides automated and manual testing on real mobile devices and browser environments. Confirm current device and platform availability before planning a test run.

### Amazon Pinpoint

> **Service status:** Amazon Pinpoint engagement features (endpoints, segments, campaigns, journeys, and analytics) reached end of support on October 30, 2026. Message APIs for SMS, voice, mobile push, OTP, and phone-number validation continue through AWS End User Messaging. See [AWS Pinpoint migration guidance](https://docs.aws.amazon.com/pinpoint/latest/userguide/migrate.html).

- Historically, Pinpoint provided customer segmentation, campaigns, journeys, and analytics for multi-channel engagement.
- Do not use these engagement features for a new design; choose a currently supported AWS service for the required messaging or campaign capability.
