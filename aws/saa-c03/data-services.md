# SAA-C03: Databases, Analytics, and Machine Learning

## Databases

### RDS

- SQL Server, Oracle, MySQL, PostgreSQL, MariaDB and Amazon Aurora are RDS type database.
- RDS is for OLTP works. Great for processing small transactions, like customer orders, banking transactions, payments and booking systems.
- Not suitable for OLAP. Use Redshift for data warehousing and OLAP tasks. Like analyzing large amount of data, reporting and sales forecasting.

#### Multi-AZ

- An exact copy of production database in another Availability Zone.
- Used for disaster recovery.
- In the event of a failure, RDS will automatically failover to the stand by instance.

#### Read Replica

- A read only copy of the primary database in the same AZ, cross-AZ or cross-region.
- Use to increase or scale read performance.
- Great for read-heavy workloads and takes the load off to primary database for read-only workloads (e.g., Business Intelligence reporting jobs).
- Automatic backup must be enabled in order to deploy a read replica.
- MySQL, MariaDB, and PostgreSQL DB instances support up to 15 read replicas per source in the same Region. Oracle and SQL Server support up to 5; see [RDS read replica limits](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstanceReadReplica.html) for engine-specific constraints.

#### Amazon Aurora

- 2 copies of data in each availability zone, with a minimum of 3 availability zone which makes it 6 copies of data.
- Aurora Replicas share the cluster volume and can be promoted during failover. Aurora also supports cross-Region replication options; choose the replica type and configuration based on recovery needs.
- Aurora has automated backup turned-on by default. Snapshots can be taken with Aurora and share with other AWS accounts.
- Aurora serverless use for simple, cost effective option for infrequent intermittent or unpredictable workloads.

#### Dynamo DB

- Stored on SSD storage.
- DynamoDB stores data redundantly across multiple Availability Zones in the selected Region.
- Eventually consistent reads are the default for many read operations and may briefly return an older value after a write. Use a strongly consistent read where supported and required.
- Strongly consistent reads return the latest value from a successful write completed before the read begins. They are supported for tables and local secondary indexes, not global secondary indexes.

##### Dynamo DB Transactions

- ACID requirement is the task for Dynamo DB Transactions.
- Dynamo DB Transactions provide developers atomocity, consistency, isolation and durability (ACID) across 1 or more tables within a single AWS account and region.
- All-or-nothing transactions.

##### On-demand Backup and Restore

- Full backups at any time.
- Zero impact on table performance or availability.
- Consistent within seconds and retained until deleted.
- Operates within same region as the source table.

##### Point-in-time Recovery (PITR)

- Protects against accidental writes or deletes.
- Restore to any point in the last 35 days.
- Incremental backups.
- Not enabled by default.
- Latest restorable - 5 minutes in the past.

##### Dynamo DB Streams and Global Tables

- Managed multi-master and multi-region replication.
  - Globally distributed application.
  - based on Dynamo DB streams.
  - Multi-region redundency for disaster recovery or high availability.
  - No application re-writes.
  - Replication latency under 1 second.

#### Document DB

- Migrating Mongo DB from on-premises to AWS, use case will be Amazon Document DB.

#### AWS Keyspaces

- Migrating big data Cassandra cluster to AWS, use case will be AWS Keyspaces.

#### Neptune

- Migrating graph databases, use cases will be Neptune.

#### QLDB (Quantum Ledger Database)

> **Service status:** Amazon QLDB support ended on July 31, 2025, and the service is no longer available. See the [AWS full shutdown notice](https://docs.aws.amazon.com/general/latest/gr/full_shutdown_services.html).

- Historically, QLDB provided a centralized ledger with a cryptographically verifiable transaction log.

#### Timestream

- Store large amount of time-series data for analysis, use cases is Timestream.

## Big Data

### Redshift and EMR

- While Redshift is a relational database, It's not a replacement for RDS in traditional application.
- Redshift provisioned RA3 and RG clusters can use Multi-AZ deployments in supported Regions. Check current node-type and Region support in the [Redshift Multi-AZ guide](https://docs.aws.amazon.com/redshift/latest/mgmt/managing-cluster-multi-az.html).
- EMR is made up of EC2 instances. This can employed with standard EC2 instance cost-saving measures.

### Kinesis, Athena and Glue

- Kinesis Data Streams supports real-time streaming ingestion and processing. Choose it when a workload needs stream processing; it is not the only AWS service that can deliver near-real-time events.
- SQS is a message queue; Kinesis Data Streams is a streaming service for ordered records. Kinesis retention can be configured for up to 365 days.
- Athena is a serverless query service for analyzing data in sources such as Amazon S3 with SQL.
- Glue is serverless ETL. It can help create Schema for data when paired with Athena.

### QuickSight and OpenSearch

- QuickSight is go-to tool for creating dashboard for visualizing data.
- OpenSearch Service supports search and analytics workloads, including logs and document collections. It can be part of an analytics pipeline but is not an ETL tool by itself.
- Amazon OpenSearch Service is the renamed successor to Amazon Elasticsearch Service. It is distinct from Elastic's Elasticsearch products.

### Data Pipeline

> **Service status:** AWS Data Pipeline is no longer available to new customers. Existing customers can continue using it. AWS documents migration options including Glue, Step Functions, and MWAA in the [Data Pipeline migration guide](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/migration.html).

- It is a managed ETL service within AWS.
- Implement automated workflows for movement and transformation of data.
- It integrates with storage services (e.g., RDS, S3) and compute service (e.g., EC2, EMR).
- Data driven and task-independent workloads are a perfect use case.

### Amazon Managed Streaming for Apache Kafka (MSK)

- It is an AWS managed service for building and running Apache Kafka streaming applications
- This service handles control plane operations (creating, updating and deleting).
- User has to manage data plane operations.
- It pushes broker logs to CloudWatch, S3 or Kinesis Data Firehose.
- API calls are logged to CloudTrail.

## Machine Learning

### Amazon Comprehend

- Amazon Comprehend is a natural language processing (NLP) service that uses machine learning to find insights and relationships in text.
- Sentiment analysis, like someone is talking bad or good thing in social media.
- Uses for index and search product reviews.
- Legal brief management.
- Process of financial documents.

### Amazon Kendra

- Uses Machine Learning to build a intelligent search service to find unstructured text documents.

### Textract

- Use Textract to convert text, handwriting and data scanned documents to text.

### Amazon Forecast

> **Availability:** AWS stopped accepting new Amazon Forecast customers on July 29, 2024. Existing customers can continue using the service; AWS points new forecasting work toward SageMaker Canvas.

- Analyze time-series data and make predictions based on that analysis.

### Amazon Fraud Detector

> **Availability:** AWS stopped accepting new Amazon Fraud Detector customers on November 7, 2025. Existing customers can continue using it. See [AWS availability guidance](https://docs.aws.amazon.com/frauddetector/latest/ug/frauddetector-availability-change.html).

- Historically, it provided customized machine-learning models for online fraud detection.

### Transcribe

- Transcribe uses machine learning to convert video and audio to text (e.g., generate closed captioning).

### Amazon Lex

- Building online chat bots use case will be Amazon Lex. This is the service that powers behind A-Lex-a.

### Amazon Polly

- Amazon Polly converts text to speech in multiple languages.

### Amazon Rekognition

- Content moderation using AI/ML, use case will be Amazon Rekognition. Deep learning-based visual analysis service. Search, verify, and organize millions of images and videos.

### Amazon SageMaker

- Ground Truth - Setup and manage labeling jobs for training datasets using active learning and human modeling.
- Notebook - Access a managed Jupyter Notebook environment.
- Training - Train and tune models.
- Inference - package and deploy machine learning model at scale.

#### Create Model

- This is the place which will provide predictions for the endpoint.

#### Create an Endpoint Configuration

- This is where to specify the model to use, inference instance type, instance count, variant name, and weight.
- This can sometimes be called a production variant.

#### Create an Endpoint

- This is where the model is published, and can be invoke the model using InvokeEndpoint() methdo.

#### Amazon SageMaker Neo

- Building custom algorithm using Tensorflow or Pytorch then upload it to Amazon SageMaker Neo to get optimized binary architecture.

- Elastic Inference to optimize cost using CPU based instance rather than GPU based instance.
- SageMaker supports automatic scaling and high availability.

### Translate

- Translating from one language to another using deep learning/neural networks, that's what Translate do.

## Media

### Elastic Transcoder

> **Service status:** Support ended on November 13, 2025. AWS recommends migrating video transcoding workflows to [AWS Elemental MediaConvert](https://aws.amazon.com/mediaconvert/).

- Elastic Transcoder was used to convert media files into formats optimized for playback on different devices.

### Kinesis Video Stream

- Video streaming at scale from millions of devices (e.g., Ring), use case will be Kinesis Vidoe Stream.
