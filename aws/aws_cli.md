# AWS CLI Commands

Replace values in angle brackets with your bucket, profile, region, key, or host values before running a command.

## IAM

- `aws configure` — Set credentials and defaults for a local AWS CLI profile; this does not create an IAM user.
- `aws iam list-users` — shows all the users in account.

## S3

- `aws s3 ls` — listing s3 buckets in aws account.
- `aws s3 mb s3://bucket-name --region <region_name>`
- `aws s3 rb s3://bucket-name` — Remove an empty bucket.
- `aws s3 rb s3://bucket-name --force` — Delete a non-versioned bucket and its objects. Destructive: verify the bucket and back up needed objects first. Retained object versions are not removed by this command.
- `aws s3 cp file.ext s3://bucket-name`
- `aws s3 cp file.ext s3://bucket-name/prefix/ --profile <profile_name> --region <region_name>` — Upload an object without changing its access policy.
- `aws s3 cp file.ext s3://bucket-name/prefix/ --acl public-read --profile <profile_name> --region <region_name>` — Grants public-read with an object ACL only when ACLs are enabled and public access is allowed. Prefer a reviewed bucket policy when public access is intended.
- `aws s3 presign s3://bucket-name/file.name --expires-in 3600` — presigning a URL in private bucket for a limited time.

## EC2

- `ssh -i <private_key_path> ec2-user@<host>` — Connect using a private key file when it is not already loaded in ssh-agent.
- `TOKEN=$(curl -sS -X PUT http://169.254.169.254/latest/api/token -H 'X-aws-ec2-metadata-token-ttl-seconds: 21600')` — Request an IMDSv2 token from an EC2 instance.
- `curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/` — Query instance metadata using the token.
- `curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/user-data` — Query user data; it may contain sensitive bootstrap information.

## CloudWatch

- `sudo yum install amazon-cloudwatch-agent` — installing cloudwatch unified agent on amazon linux 2 machine.
- `sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-config-wizard` — configuring cloudwatch agent wizard.
- `sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:/opt/aws/amazon-cloudwatch-agent/bin/config.json` — starting the cloudwatch agent.
