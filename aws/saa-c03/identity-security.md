# SAA-C03: Identity, Security, and Governance

## IAM(Identity and Access Management)

- IAM is a Global Service.
- IAM groups can contain users, but cannot contain other groups.
- ARN stands for Amazon Resource Name.
- Follow the principle of least privilege: grant only the permissions needed for the task.
- Use groups to manage shared permissions for IAM users when that fits the access model.

### Roles

- An IAM role is an identity with a set of permissions and a trust policy that defines who or what can assume it.
- A role is not temporary, but the credentials issued when it is assumed are temporary.
- Attach an instance profile with an IAM role to EC2 workloads that need AWS access instead of storing long-lived access keys on the instance.
- Policies control a role's permissions.

## Security

### DDoS

- A distributed denial-of-service (DDoS) attack attempts to make a website or application unavailable to users.
- Common Layer 3/4 attacks include SYN floods and amplification attacks.
- Layer 7 attacks target application requests, such as floods of HTTP GET or POST requests.

### CloudTrail

- CloudTrail records AWS account activity, including management events by default. Data events must be selected separately. Trails can deliver logs to S3 and CloudWatch Logs; CloudTrail Lake can also store events.

### Shield

- Shield Standard provides automatic protection against common network and transport layer DDoS attacks. Shield Advanced adds protections and application-layer capabilities when used with AWS WAF.
- Shield Advanced starts at $3,000 per month per organization with a one-year commitment, plus usage charges. The subscription includes access to the Shield Response Team; check current [Shield pricing](https://aws.amazon.com/shield/pricing/) before estimating costs.

### WAF

- AWS WAF filters web requests and can help mitigate application-layer attacks, SQL injection, and cross-site scripting.
- Blocking specific countries or IPs can be achieved by AWS WAF.

### Firewall Manager

- Multiple AWS accounts and resources that need to be secured centrally.

### GuardDuty

- GuardDuty analyzes supported account and workload data sources to identify suspicious activity and potential threats. It uses threat intelligence and machine-learning techniques.
- Its data sources include CloudTrail management events, VPC Flow Logs, and DNS logs, with other protection plans adding sources such as S3 data events and runtime activity.
- GuardDuty findings appear in the GuardDuty console and can be routed through EventBridge to start a response workflow, such as invoking Lambda.

### Macie

- Macie analyzes S3 objects to discover sensitive data such as personally identifiable information and financial data.
- Macie can support privacy and data-protection work, but using it does not by itself establish HIPAA or GDPR compliance.
- Macie alerts can be sent to Amazon EventBridge and integrate with event management systems.
- Automate remediation actions using other AWS services, such as Step Functions.

### Inspector

- Amazon Inspector continuously scans supported EC2 instances, ECR container images, and Lambda functions for software vulnerabilities and unintended network exposure. EC2 scans include package vulnerabilities and network reachability; they are not one-time or weekly VPC assessments.

### KMS and CloudHSM

#### AWS KMS

- KMS is a managed service, makes it easy to create and control encryption keys that is use to encrypt data.
- KMS keys (formerly called customer master keys, or CMKs) are used to protect data-encryption keys and other cryptographic operations. Key policies and IAM policies control who can use or manage a key.
- Shared tenancy of underlying hardware.
- Has ability to automatic key rotation.
- Automatic key generation.

##### KMS key material

- KMS can generate and manage key material in AWS KMS HSMs.
- A customer can import key material into a KMS key.
- A KMS custom key store can use key material generated in an AWS CloudHSM cluster.

##### Permissions

- Use the key policy. Controlling access this way means the full scope of access to the CMK is define in a single document (the key policy).
- Use IAM policies combination with key policies. Controlling access this way enables to manage all the permissions for IAM identities in IAM.
- Use grants in combination with the key policy. Controlling access this way enables to access to the CMK in the key policy, as well as users to delegate their access to others.

#### CloudHSM

- It is a dedicated HSM.
- Full control over underlying hardware.
- Full control of users, groups, keys.
- No automatic key rotation.

### Secrets Manager

- Secrets manager are used for storing application secrets such as database credentials, API keys, SSH keys, passwords etc.
- Applications use the secret manager API.
- Rotating credentials is easy but when enabled secrets manager will rotate credentials immediately.
- Making sure that all the application are configured to use secrets manager before enabling credential rotation.

### Parameter Store

- Parameter Store standard parameters are available at no additional charge; advanced parameters incur charges and support higher limits. Compare cost and features for the workload.
- Parameter Store supports up to 10,000 standard and 100,000 advanced parameters per account and Region. Choose Secrets Manager when managed secret rotation or secret-specific features are required, not only because a parameter count exceeds 10,000.

### Presigned URLs

- Use to share files from private bucket in S3.

### Advanced IAM Policies

- Not explicitly allowed == implicitly denied.
- Explicitly deny > everything else.
- Only attach policies has effect.
- AWS evaluates applicable policies together. An explicit deny overrides an allow; the effective result also depends on policy type and principal.
- Policies are AWS managed and customer managed.

### AWS Certificate Manager

- AWS Certificate Manager integrates with Elastic Load Balancing, CloudFront and API Gateway.
- Eligible public certificates provisioned through ACM are available without an additional certificate charge for supported integrated AWS services. ACM can renew eligible certificates automatically; it does not replace an application's full TLS configuration or compliance work.

### Audit Manager

- Continuous audting or automating auditing reports about HIPAA or GDPR compliance.

### Artifact

- Used for audit of the compliance report.

### Cognito

- User pool is a directories that provides sign-up and sign-in features of application.
- Identity pool allows users to access other AWS services.
- Cognito user pools and identity pools can be used separately or together: user pools handle user sign-in, while identity pools provide temporary AWS credentials to supported identities.

### Amazon Detective

- Amazon Detective operates accross multiple AWS services and analyze the root cause of an event.

### Network Firewall

- Filtering network traffic before it reaches to internet gateway or requires intrusion prevention systems or any hardware firewall requirements.

### Security Hub

- Single place to view all security alerts across multiple AWS security services and AWS accounts.

## Governance

### Organizations

- Service control policies (SCPs) set the maximum permissions available to principals in member accounts; they do not grant permissions and do not affect the organization's management account. They can restrict the member account's root user.
- Organization trails can deliver CloudTrail logs to a central S3 bucket, which helps with centralized auditing. Configure coverage, retention, access, and encryption to match the organization's requirements.
- Isolating workloads into separate account is a great way to add more layers of security and controls. Avoid answers that lump everything together.

#### AWS Config

- Standardization, Any time a "rule" need to be set up for an account, using Config to check for the compliance.
- AWS Config can trigger remediation actions, including Systems Manager Automation documents or Lambda functions, when a configured rule detects noncompliance.
- Know What Changed, Config is the one-stop-shop to see what changed. It will provide a history of all of the architecture.

#### Authentication

- Choose an identity service based on the users and access pattern. IAM Identity Center supports workforce access to AWS accounts and applications; Cognito supports identity features for customer-facing applications.
- Active Directory is a Microsofts Directory service. If it is in the cloud then use case is Managed Microsoft AD. For on-premise AD's use case will be AD Connector.
- For cross-account access, an IAM role with temporary credentials is usually preferable to creating long-lived IAM user credentials in another account.

#### AWS Cost Management

- AWS Cost Management best practice is to using combination of Cost Explorer, AWS Budgets and tags.
- Get ahead of problems by creating proactive alerts. When users get to the 80% threshold, telling someone via SNS.
- Cost alerts can notify operators when spending approaches a threshold. Automate shutdowns only for resources where the operational impact is understood and acceptable.
- Detailed reports and exploring costs. This questions will usually involve AWS Cost and Usage Reports or Cost Explorer for in-depth reporting purposes.
- Use AWS Compute Optimizer to generate recommendation on implementing more accurate compute sizes based on actual needs.

#### Trusted Advisor

- It's free but need a business or enterprise support plan to get most useful checks.
- There are limits to trusted advisor. It's strictly auditing tool and it will not solve the problems by itself.
- Some Trusted Advisor findings can be routed through EventBridge to trigger an automated response; check that the specific check exposes the needed event.

#### Account and Licenses

- AWS Control Tower helps set up and govern a multi-account AWS environment with automated account provisioning and controls.
- Leverage Preventive and Detective guardrails within AWS Control Tower. They are implemented via SCPs and AWS Config respectively.
- AWS License Manager provides a simplified way to manage licenses from supported vendors to prevent license abuse and overcharges. It works on AWS and on-premises.

#### Infrastructure and Deployments

- AWS Service Catalog allows end users to provision pre-approved products and services via shared catalog portfolios. These catalogs are written in CloudFormation.
- AWS Proton can empower developers to automate the provisioning of their entire application stack for container-based or serverless architecture.

#### AWS Well-Architected Tool

- Use case of AWS Well-Architected Tool to document architectural decisions and their measurements against well-stablished AWS industry  best practices.

#### AWS Health

- AWS Health is a dashboard and service meant to provide notifications of both public and account-specific events within AWS.
- AWS Health reports public service events and account-specific operational events, including some EC2 maintenance notifications. Supported events can be routed through EventBridge for automation.
