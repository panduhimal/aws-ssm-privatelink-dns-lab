# AWS SSM + PrivateLink DNS Lab

Terraform lab showing how private DNS on SSM interface endpoints affects the **whole VPC**, including the public subnet.

## Architecture

- VPC with a public subnet (route to an Internet Gateway) and a private subnet (local routes only), in one AZ
- One Amazon Linux 2023 instance in each, managed through SSM Session Manager
- `ssm`, `ssmmessages` and `ec2messages` interface endpoints in the private subnet, with private DNS
- Endpoint security group: inbound 443 from the VPC CIDR
- Instance security group: no inbound, outbound 443 only
- VPC Flow Logs to CloudWatch

![Archecture Diagram](./arch_diagram.png)

## Modules

| Module            | Creates                                           |
| ----------------- | ------------------------------------------------- |
| `modules/network` | VPC, subnets, routing, endpoints, flow logs       |
| `modules/auth`    | IAM roles for SSM and Flow Logs, instance profile |
| `modules/compute` | EC2 instances and their security group            |

## Prerequisites

- Terraform >= 1.17, AWS provider ~> 6.75
- AWS CLI v2 with the Session Manager plugin
- AWS credentials

## Usage

```bash
cp dummy.tfvars terraform.tfvars   # then replace every "xxxxxx"
terraform init
terraform apply
```

| Variable              | Allowed or example value        |
| --------------------- | ------------------------------- |
| `region`              | `ap-southeast-2` or `us-east-1` |
| `project_prefix`      | `aws-ssm-privatelink-dns-lab`   |
| `environment`         | `dev`, `stage` or `prod`        |
| `vpc_cidr_block`      | `10.0.0.0/16`                   |
| `public_subnet_cidr`  | `10.0.1.0/24`                   |
| `private_subnet_cidr` | `10.0.2.0/24`                   |
| `ec2_instance_type`   | `t2.micro` or `t3.micro`        |

## Verify

```bash
aws ssm start-session --region <region> --target <instance-id>
```

## Break it

1. In `modules/network/interface_endpoints.tf`, set the ingress `cidr_blocks` to `[var.private_subnet_cidr]`.
2. Run `terraform apply`, then reboot the public instance.
3. The public instance still resolves private IPs, but Flow Logs show `REJECT` and it goes offline in SSM.
4. Restore `[aws_vpc.main.cidr_block]`, apply and reboot again.

## Cleanup

Interface endpoints, EC2 instances and public IPv4 addresses incur charges.

```bash
terraform destroy
```
