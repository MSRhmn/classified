# SAA-C03: Compute and Storage

## Amazon S3 (Simple Storage Service)

- S3 stores objects such as documents, images, videos, backups, and machine images. It is object storage, not a block device or a database engine.
- Total volume of data and number of objects is unlimited in S3.
- An object can be up to 50 TB. Multipart upload is required for objects larger than 5 GB; see [S3 object and multipart upload limits](https://docs.aws.amazon.com/AmazonS3/latest/userguide/qfacts.html).
- A bucket is a container for objects. In the general-purpose bucket global namespace, bucket names must be globally unique; AWS also offers account regional namespaces.
- S3 stores objects identified by keys. An object includes its data and metadata; a key is not necessarily a filesystem path.
- In a versioning-enabled bucket, each object version has a version ID.
- Metadata which is data about the data that is stored in S3 Bucket. (i.e. content-type, last-modified)

### Securing Data with S3 Block Public Access

- New buckets and their objects are private by default. Public access also depends on account and bucket Block Public Access settings.
- Where ACLs are enabled and public access is permitted, an object ACL can grant public access. A bucket policy can also grant public access, subject to Block Public Access settings.
- S3 scales automatically with demand.

### S3 Versioning

- Each write creates a new version. A normal delete inserts a delete marker; it does not permanently remove previous versions. Once enabled, versioning can be suspended but not returned to the unversioned state.
- It is a great backup tool.
- Can be integrated with lifecycle rules.
- MFA Delete can require multi-factor authentication for permanently deleting object versions or changing the bucket's versioning state. It is separate from ordinary MFA sign-in.

### S3 Classes

#### S3 Standard Options

- S3 Standard
- S3 Standard-Infrequent Access
- S3 Standard One Zone-Infrequent Access
- S3 Intelligent-Tiering

#### S3 Glacier Options

- Glacier Instant Retrieval
- Glacier Flexible Retrieval
- Glacier Deep Archive

### Life Cycle Management

- Automate moving of objects between different storage tiers.
- Can be used in conjunction with versioning.
- Can be applied to current version as well as previous versions.

### S3 Objects Lock and Glacier Vault Lock

#### S3 Objects Lock

- S3 Object Lock provides write-once, read-many (WORM) retention for object versions.
- Object Lock settings apply to object versions. A bucket can also have default retention settings for new versions.

- S3 Object Lock, comes with two modes (governance mode and compliance mode):
  - Governance mode - Users cannot overwrite or delete a protected object version or change its lock settings unless they have the required permissions and bypass governance retention.
  - Compliance mode - A protected object version cannot be overwritten or deleted by any user, including the AWS account root user, before its retention period expires.

#### S3 Glacier Vault Lock

- S3 Glacier Vault Lock helps you to easily deploy and enforce compliance controls for individual S3 Glacier vaults with a Vault Lock policy. You can specify controls such as "write once read many" (WORM) in a Vault Lock policy and lock the policy from future edits. Once locked, policy can no longer be changed.

### S3 Encryption

#### Encryption in transit

- SSL/TLS
- HTTPS

#### Encryption at rest

##### Server Side Encryption

- SSE-S3 (AES 256-bit)
- SSE-KMS (KMS Managed Keys)
- SSE-C (customer-provided encryption keys)

##### Client Side Encryption

- Client-side encryption means encrypting data before sending it to S3; the client or an associated key-management system handles the encryption keys.

##### Enforcing Encryption with a Bucket Policy

- A bucket policy can deny uploads that do not meet the bucket's required encryption conditions. With default server-side encryption, an explicit encryption request header is not always required; validate the exact policy condition before enforcing one.

### S3 Performance

- Prefix - bucketname/folder/subfolder/file.txt > /folder/subfolder
- S3 supports at least 3,500 PUT/COPY/POST/DELETE or 11,000 GET/HEAD requests per second per partitioned prefix. S3 scales gradually as request rates rise; see [S3 performance guidance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/optimizing-performance.html).
- Distributing requests across prefixes can increase aggregate throughput, but the result depends on traffic patterns and how quickly S3 scales.
- SSE-KMS requests are also subject to AWS KMS request quotas, which vary by Region and can be increased in some cases.
- Multipart uploads for uploading files to increase performance. Should be used for any files that is over 100 MB, required for file over 5 GB.
- Use byte-range requests to download parts of an object in parallel when the workload benefits from parallel reads or partial retries.

### S3 Replication

- Replicate objects from one bucket to another. Supported for both cross region and same region replication.
- Objects in a existing bucket are not replicated automatically.
- Delete markers are not replicated by default in S3 replication; delete-marker replication can be enabled in supported replication configurations.

## Amazon EC2 (Elastic Compute Cloud)

- https://instances.vantage.sh/ (EC2 Instance Info)

### Ports Info

- 22 SSH (Secure Shell) - For login into Linux.
- 21 FTP (File Transfer Protocol) - Upload files into file file share.
- 22 SFTP (Secure File Transfer Protocol) - Upload files using SSH.
- 80 HTTP - Access unsecured website.
- 443 HTTPS - Access secured website.
- 3389 RDP (Remote Desktop Protocol) - Log into a windows instance.

### EC2 Purchasing Options

- On-Demand Instances - short time workload, testing, predictable pricing, pay by hour or second, depending on the type of instance. Without paying any upfront.

- Reserved Instances - A one- or three-year pricing commitment for eligible EC2 usage. The discount depends on payment option, instance attributes, and scope; regional and zonal scopes have different benefits.

  - Standard Reserved Instances - Lower-cost commitment with less flexibility to change instance attributes.

  - Convertible Reserved Instances - A commitment with options to exchange for eligible configurations of equal or greater value.

- Savings Plans are another pricing commitment for eligible compute usage; compare them with Reserved Instances for the workload.

- Spot Instances use spare EC2 capacity at a discount and can be interrupted when AWS needs the capacity. They suit interruption-tolerant workloads such as batch processing, CI/CD, and distributed compute. Stateful or critical workloads can use Spot when designed to handle interruption and recover safely. Spot price and discount vary; use a service such as EC2 Fleet or Spot Fleet to request capacity across pools.

- Dedicated Hosts
  - Compliance - Regulatory requirements that may not support multi-tenant virtualization.
  - Licensing - Dedicated Hosts can help meet licensing requirements that depend on physical sockets or cores. Confirm eligibility with the software vendor and AWS documentation.
  - On-Demand - Available without a long-term reservation.
  - Reserved - A reservation can reduce the price in exchange for a commitment; check current pricing and terms.

### Security Groups and Bootstrap scripts

- Security groups are stateful virtual firewalls for network interfaces. A new security group blocks inbound traffic and allows outbound traffic by default; the default VPC security group also allows inbound traffic from resources associated with that same group.
- A security group can be associated with multiple network interfaces, and a network interface can have multiple security groups.
- Security groups live outside the EC2 instances.
- Security groups are stateful.
- EC2 user data can provide bootstrap commands or configuration to an instance at launch.
- On Linux, cloud-init commonly runs EC2 user data commands with root privileges when an instance launches. Behavior depends on the AMI and configuration.
- Instance metadata is information about an EC2 instance, such as its instance ID and networking details.
- Code running on an EC2 instance can query the instance metadata service. Prefer IMDSv2 and avoid exposing metadata responses to untrusted processes.

### EC2 Networking

- ENI (Elastic Network Interface) - For basic, day to day networking.
- EN (Enhanced Networking) - Uses single root i/o virtualization (SR-IOV) to provide high performance. Depending on instance type, Enhanced Networking can be enabled using
- ENA (Elastic Network Adapter) - Provides enhanced networking on supported instance types; bandwidth depends on the instance type.
  - VF (Intel 82599 Virtual Function Interface) - Supports network speeds upto 10 Gbps for supported instance types. Typically used on older instances.
- EFA (Elastic Fabric Adapter) - accelerates high performance computing (HPC) using os-bypass and machine learning applications.

### EC2 Placement Group

- Placement group support and limits vary by instance type and placement group strategy. Check the current EC2 documentation for the selected instance type.
- AWS recommends homogenous instances within cluster placement groups.
- Placement group merging is not allowed.
- Some placement-group changes require stopping an instance and using the EC2 API or CLI. Check the current procedure and instance-type constraints before changing a running design.

  - Cluster - Grouping of instances with a single availability zone. Recommended for applications that need low latency or high network throughput or both.

  - Spread - Spread placement group is a group of instances that each placed on distinct underlying hardware. Spread placement groups are recommended for applications that have small number of critical instances that should be kept separate from each other.

  - Partition - Spreads your instances across logical partitions such that groups of instances in one partition do not share the underlying hardware with groups of instances in different partitions. e.g., Hbase, HDFS, Cassandra.

### vCenter and VMware

- vCenter can be deplyed into AWS cloud using VMware.
- vCenter on AWS allows you to extend your private cloud to the AWS cloud.

### Outposts

- extending AWS into data center this is where outposts comes in.
- AWS outposts racks for large deployment.
- AWS servers for smaller deployments.

## EBS (Elastic Block Store) & EFS (Elastic File System)

### EBS Volume Types

- Block storage volumes that can attach to supported EC2 instances.
- Automatically replicated within a single availability zone to protect against hardware failure.
- Designed for mission critical data like production workloads.
- EBS Elastic Volumes operations can change supported volume sizes, types, and performance settings while a volume is attached. Monitor the modification and workload because performance can vary during the change.

- SSD(Solid State Disk):

  - General Purpose SSD (gp2):
    - 3 IOPS per GiB, upto maximum of 16,000 IOPS per volume.
    - gp2 volumes smaller than 1 TB can burst upto 3,000 IOPS.
    - Good for boot volumes, development and test applications that are not latency sensitive.

  - General Purpose SSD (gp3):
    - Predictable 3000 IOPS baseline performance and 125 MiB/s regardless of volume size.
    - Ideal for applications that require high performance at a low cost, such as MySQL, cassandra, virtual desktops and Hadoop analytics.
    - gp3 can provide higher throughput than gp2; current maximums depend on the volume configuration and attached instance.

  - Provisioned IOPS SSD (io1):
    - Suitable for latency sensitive and OLTP applications
    - Provisioned IOPS and throughput depend on volume size, volume settings, and the attached instance.
    - Designed for I/O-intensive and latency-sensitive workloads.

  - Provisioned IOPS SSD (io2):
    - Suitable for latency sensitive and OLTP applications
    - Supports higher IOPS and throughput configurations than io1 on supported Nitro-based instances.
    - Designed for 99.999% volume durability.

- HDD (Hard Disk Drive):

  - Throughput Optimized HDD (st1):
    - Low cost HDD Volume.
    - Maximum throughput of 500 MB/s per volume.
    - Frequently accessed, throughput-intensive workloads.
    - Suitable for Big data, Data warehouse, ETL (Extract Transoform and Load) and log processsing. **
    - Cannot be a boot volume.

  - Cold HDD (sc1):
    - Maximum throughput of 250 MB/s per volume.
    - Less frequently access data. A good choice for colder data requiring less scans per day.
    - This is the lowest cost volume.
    - Cannot be a boot volume.

### Volumes and Snapshots

- EBS snapshots are stored in AWS-managed S3 infrastructure; they are not ordinary objects that you manage directly in an S3 bucket.
- Snapshots are point-in-time photographs of the volumes and are incremental in nature.
- The first snapshot can take longer because it copies the volume's data; later snapshots are incremental. For application-consistent backups, quiesce or stop the application as appropriate before taking the snapshot.
- Snapshots can be shared between AWS accounts as well as between regions, but first it needs to be copied in target region.
- EBS volumes can be resized in the fly as well as changing of the volume types.

### AMIs EBS vs Instance Store

- Instance store volumes are sometimes called ephemeral storage.
- EBS data persists across an instance reboot. Instance-store data generally survives a reboot on the same instance, but is lost when the instance is stopped, hibernated, terminated, or its underlying host fails.
- Instance-store data is lost when the instance is stopped, hibernated, or terminated, or if the underlying host fails.
- An EBS root volume is configured for deletion on termination by default, but this can be changed. Instance-store root volumes do not persist after instance termination.
- An AMI is just a blueprint for EC2 instance.

### Volume Encryption

#### Encrypted Volumes

- Data at rest is encrypted inside the volume.
- All data in flight moving between the instance and volume is encrypted.
- All snapshots are encrypted.
- All volumes created from snapshots are encrypted.

#### Encrypt Voumes

- Create a snapshot of the unencrypted volume.
- Create a copy of the snapshot and select the encryption option.
- Create an AMI from the encrypted snapshot.
- Use the AMI to launch the new encrypted instance.

### EC2 Hibernation

- Preserves the in-memory (RAM) data on persistent storage (EBS).
- Much faster in boot up because there is no need to reload the operating system.
- Linux instances must have less than 150 GiB of RAM; Windows instances must have no more than 16 GiB.
- Hibernation requires an EBS-backed instance with an encrypted, sufficiently large root volume, a supported instance type, and a supported AMI. See [EC2 hibernation prerequisites](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/hibernating-prerequisites.html).
- An instance cannot remain hibernated for more than 60 days. Hibernation is available for eligible On-Demand and Spot instances, not a separate Reserved Instance purchase type.

### Elastic File System(EFS)

- Highly scalable shared storage using NFS.
- Supports the Network File System version 4(NFSv4) protocol.
- With Elastic throughput, pay for storage used and throughput consumed without provisioning throughput in advance. Other throughput modes have different billing models.
- Can scale upto petabytes.
- Supports thousands of concurrent NFS connection.
- Data is stored accross multiple AZs within a region.
- Read after write consistency.

### FSx

- Amazon FSx includes managed file systems with different protocols and deployment options. Availability Zone and operating-system support depend on the FSx service type.

#### EFS

- Distributed, highly resilient storage for linux instances and linux-based application.

#### Amazon FSx for Windows

- Centralized storage for windows-based application, such as Active Directory, Sharepoint, Microsoft SQL Server, Workspaces, IIS Web Server or any other native Microsoft application.

#### Amazon FSx for Lustre

- High-speed, high-capacity distributed storage. This will be for application that do high performance computing (HPC), financial modeling etc. FSx for lustre can store data directly on S3.

### AWS Backup

  - Use AWS Backup to backup AWS services, such as EC2, EBS, EFS, FSx for Lustre, FSx for windows file server and Storage Gateway.
  - AWS Organization can be conjunctioned with AWS Backup to backup different AWS services across multiple AWS accounts.
  - Backup gives centralized control, by automating backups and defining life cycle policies for data. To get better compliance, enforcing backup policies, ensuring backups are encrypted and audit them once they are completed.
