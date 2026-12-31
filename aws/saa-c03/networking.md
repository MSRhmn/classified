# SAA-C03: Networking

## VPC

- VPC is a logical data center in AWS.
- Consists of internet gateways (virtual private gateways), route tables, network access control lists, subnets and security groups.
- 1 subnet is always in 1 availability zone.

### NAT Gateways

- A highly available, managed Network Address Translation (NAT) service that instances in private subnets can use to connect to services in other VPCs, on-premises networks, or the internet.
- Redundent inside the availability zone.
- Supports 5 Gbps of bandwidth by default and automatically scales up to 100 Gbps; see [NAT gateway limits](https://docs.aws.amazon.com/vpc/latest/userguide/nat-gateway-basics.html).
- No need to patch.
- Not associate with security groups.
- Automatically assigned a public IP address.
- If there is resources in multiple availability zone and they share a NAT gateway. In the event NAT gateways zone is down, resource in other availability zone will lose internet access.
- To create a availability zone-independent architecture, create NAT gateway in each availability zone and configure routing to ensure resources use the NAT gateway in the same availability zone.

#### Network ACLs

- VPC automatically comes with a default network ACL, by default it allows all inbound and outbound traffic.
- By default custom network ACLs denies all inbound and outbound traffic untill rules are added.
- Each subnet in VPC must be associated with a network ACL. If not explicitly associated with a network ACL, the subnet will automatically associate with the default netowork ACL.
- Network ACLs support both allow and deny rules for IP ranges. Security groups support allow rules only and are stateful.
- Network ACLs can be associate with multiple subnets; however, a subnet can be associated with a only 1 ACL at a time. When a new network ACL attached to a subnet the previous association is removed.
- Network ACLs are numbered list of rules that are evaluated in order, starting with the lowest numbered rule.
- Netwrok ACLs have separate inbound and outbound rules and each rule can either allow or deny traffic.
- Network ACLs are stateless; responses to allowed inbound traffic are subject to the rules for the outbound traffic (and vice versa).

#### VPC Endpoints

- AWS VPC (Virtual Private Cloud) endpoints allow you to privately connect your Amazon Virtual Private Cloud to other AWS services without requiring internet access. They provide secure and efficient communication between your VPC and AWS services, improving security, performance, and compliance.
- Use cases will be AWS services without leaving the amazon internal network.
- 2 types of VPC Endpoints, interface endpoints and gateway endpoints.
- Gateways endpoints only supports S3 and DynamoDB.

#### VPC Peering

- Allows 1 VPC to connect another via direct network route using private IP addresses.
- VPC peering does not provide transitive routing. VPCs need direct peer connections to communicate, or can use a transit gateway for hub-and-spoke routing.
- Peer between regions is available.
- No overlapping CIDR address ranges.

#### AWS PrivateLink

- Peering VPCs to tens, hundreds or thousands of customer VPCs.
- Doesn't require VPC peering; no route tables, NAT Gateways, Internet Gateways etc.
- An endpoint service commonly uses a Network Load Balancer or Gateway Load Balancer; interface endpoints create endpoint network interfaces in consumer subnets.

#### AWS VPN CloudHub

- If several sites each have a VPN connection, AWS Site-to-Site VPN CloudHub can connect them through a hub-and-spoke design over the public internet. Traffic between sites and AWS is encrypted.
- AWS VPN CloudHub is low cost and easy to manage. Though it operates over the public internet. All traffic between the customer gateway and AWS VPN CloudHub is encrypted.

#### Direct Connect

- Direct Connect directly connects data centers to AWS.
- Useful for high-throughput workloads (e.g., lots of network traffic)
- Provides private connectivity with predictable network paths. Direct Connect traffic is not encrypted by default; use an appropriate encryption option when required.

#### Transit Gateway

- Transit Gateway route tables can control which attached networks can route to one another.
- Works with Direct Connect as well as VPN connections.
- Supports IP multicast (not supported by any other AWS services).

#### AWS Wavelength

- 5G increasing application speeds at the edge using mobile networks.

## Route 53

- CName records cannot be used with root level domain aka naked domain. Given the choice alwasy choose alias record over CName.
- EC2 DNS name cannot be use to create alias record.
- Commond DNS record types - SOA record, CName record, NS record, A record.
- Domain names can be bought directly with AWS. It can take upto 3 days to register depending on the circumstances.
- 7 available routing policies with Route 53. Simple, Weighted, Failover, Geolocation, Geoproximity, Latency and Multivalue Routing Policy.

### Health Checks

- Health checks can be attached with individual record sets.
- Route 53 does not delete a record when its health check fails. Supported routing policies can stop returning an unhealthy record while the check remains unhealthy.
- SNS notification can be applied to alert about failed health checks.

### Simple Routing Policy

- With simple routing policy, one record with multiple IP addresses. If multiple values are specified in the record, Route 53 returns all values to the user in a random order.

### Weighted Routing Policy

- Certain amount of traffic into a individual region with percent, that is where weighted routing policy comes in.

### Latency Routing Policy

- Depending on the latency on client-server user will send to the lowest latency region.

### Failover Routing Policy

- If active site fails then Route 53 automaticlly sends user to the passive site.

### Geolocation routing policy

- Route traffic based on the location of the users. Geolocation routing sends clients to the specific region.

### Geoproximity routing policy

- Lets Route 53 traffic route to resources based on the geographic location of the users and resources.
- Optionally choose to route more traffic or less to a given resource by specifying a value, knows as a bias.
- To use geoproximity routing, will have to use route 53 "tarffic flow".

### Multivalue answer routing policy

- Mutltiple records with multiple IP addresses with health check option. redirects users to healthy location if any location is unhealthy.

## Elastic Load Balancers

### Application Load Balancers (Network Layer 7)

- A listener checks for connection requests from clients, using the protocol and port that is configured.
- Rules determine how the load balancer routes the requests to its registered targets. Each rule consists of a priority, one or more actions and one or more conditions.
- Each target group routes requests to one or more registered targets, such as ec2 instances, using the protocol and port number as specified.
- Application Load Balancers route HTTP and HTTPS traffic, including WebSocket and gRPC use cases; they do not provide a general TCP or UDP listener.
- to use HTTPS there must be one SSL/TLS server certificate on the load balancer. The load balancer uses server certificate to terminate the frontend connection and decrypt requests from the clients before sending them to the targets.

#### Network Load Balancers (Network Layer 4)

- Use cases, where need extreme performance.
- Needed where protocols are not supported by Application Load Balancers.
- A Network Load Balancer can terminate TLS when configured with a TLS listener and certificate.

#### Classic Load Balancers (Network Layer 4/7)

- 504 error means the gateway has timed out. The application is not responding within the idle timeout period. Basically the web server or the database server is down.
- To check the clients IPv4 address from the EC2 instance use case will be X-Forwarded-For header.

#### Sticky Sessions

- Sticky sessions route a client to the same target for a configured duration. They can help with applications that keep session state on a target, though storing session state externally is often more resilient.
- Application Load Balancer stickiness is configured on a target group.

#### Deregistration Delay/Connection Draining

- Enabled Deregistratin delay keep existing connection open if the ec2 instance become unhealthy.
- Disable Deregistration Delay if the connection needs to close immediately to the instances that are de-registered or become unhealthy.

## Caching

### CloudFront

- S3 static website endpoints do not provide HTTPS. CloudFront is the common AWS-native option for serving an S3 static website over HTTPS; other architectures can use a different HTTPS-capable front end.

### Global Accelerator

- Reduce issues with customers caching old IP addresses.

### Database Caching

- DynamoDB is a managed key-value and document database; ElastiCache and DAX are caching services with different integration models.
- ElastiCache for Valkey and Redis OSS supports backups for node-based and serverless caches. Node-based Memcached does not support backups, while Serverless Memcached does; see [ElastiCache backup support](https://docs.aws.amazon.com/AmazonElastiCache/latest/dg/backups.html). DAX accelerates DynamoDB reads and is not a backup service; protect the underlying DynamoDB table with DynamoDB backups.
