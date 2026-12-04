# Cloud Infra Foundations

Multi-cloud Infrastructure as Code (IaC) setup using Terraform to provision a baseline web architecture on both **GCP** and **AWS**.

## Architecture

Both environments deploy the same isolated network topology in Europe (`europe-west1` on GCP, `eu-west-3` on AWS):

```mermaid
graph LR
    subgraph "VPC (Europe)"
        direction TB
        VM["Compute Instances (x2)"]
        DB[(Managed PostgreSQL)]
    end

    DNS["DNS A Record"] --> VM
    VM <--> DB
```

* **Network:** Custom VPC with private peering/subnets for database isolation.
* **Compute:** Two Linux VM instances (`e2-micro` / `t3.micro`) deployed for basic high availability.
* **Database:** Managed PostgreSQL 15 instance (`Cloud SQL` / `RDS`) accessible only within the VPC.
* **DNS:** Managed zone with an `A` record resolving to the instances' public IPs.

## Project Structure

```text
.
├── environments/
│   ├── aws/              # AWS deployment configuration
│   └── gcp/              # GCP deployment configuration
└── modules/
    ├── aws-foundation/   # Reusable AWS infrastructure module
    └── gcp-foundation/   # Reusable GCP infrastructure module
```

## Usage

Navigate to the target environment directory and run standard Terraform commands:

```bash
cd environments/gcp # or environments/aws
terraform init
terraform validate
terraform plan
```

## Execution Plans

<details>
<summary>GCP Terraform Plan (9 resources)</summary>

```text
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.gcp_foundation.google_compute_global_address.private_ip_address will be created
  + resource "google_compute_global_address" "private_ip_address" {
      + address            = (known after apply)
      + address_type       = "INTERNAL"
      + creation_timestamp = (known after apply)
      + effective_labels   = {
          + "goog-terraform-provisioned" = "true"
        }
      + id                 = (known after apply)
      + label_fingerprint  = (known after apply)
      + name               = "foundation-vpc-private-ip"
      + network            = (known after apply)
      + prefix_length      = 16
      + project            = "cloud-infra-foundation"
      + purpose            = "VPC_PEERING"
      + self_link          = (known after apply)
      + terraform_labels   = {
          + "goog-terraform-provisioned" = "true"
        }
    }

  # module.gcp_foundation.google_compute_instance.default[0] will be created
  + resource "google_compute_instance" "default" {
      + can_ip_forward       = false
      + cpu_platform         = (known after apply)
      + creation_timestamp   = (known after apply)
      + current_status       = (known after apply)
      + deletion_protection  = false
      + effective_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + id                   = (known after apply)
      + instance_id          = (known after apply)
      + label_fingerprint    = (known after apply)
      + machine_type         = "e2-micro"
      + metadata_fingerprint = (known after apply)
      + min_cpu_platform     = (known after apply)
      + name                 = "app-vm-1"
      + project              = "cloud-infra-foundation"
      + self_link            = (known after apply)
      + tags_fingerprint     = (known after apply)
      + terraform_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + zone                 = "europe-west1-b"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + guest_os_features          = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + architecture           = (known after apply)
              + image                  = "debian-cloud/debian-12"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + resource_policies      = (known after apply)
              + size                   = (known after apply)
              + snapshot               = (known after apply)
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)
      + guest_accelerator (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = (known after apply)
          + network_attachment          = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)
      + scheduling (known after apply)
    }

  # module.gcp_foundation.google_compute_instance.default[1] will be created
  + resource "google_compute_instance" "default" {
      + can_ip_forward       = false
      + cpu_platform         = (known after apply)
      + creation_timestamp   = (known after apply)
      + current_status       = (known after apply)
      + deletion_protection  = false
      + effective_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + id                   = (known after apply)
      + instance_id          = (known after apply)
      + label_fingerprint    = (known after apply)
      + machine_type         = "e2-micro"
      + metadata_fingerprint = (known after apply)
      + min_cpu_platform     = (known after apply)
      + name                 = "app-vm-2"
      + project              = "cloud-infra-foundation"
      + self_link            = (known after apply)
      + tags_fingerprint     = (known after apply)
      + terraform_labels     = {
          + "goog-terraform-provisioned" = "true"
        }
      + zone                 = "europe-west1-b"

      + boot_disk {
          + auto_delete                = true
          + device_name                = (known after apply)
          + disk_encryption_key_sha256 = (known after apply)
          + guest_os_features          = (known after apply)
          + kms_key_self_link          = (known after apply)
          + mode                       = "READ_WRITE"
          + source                     = (known after apply)

          + initialize_params {
              + architecture           = (known after apply)
              + image                  = "debian-cloud/debian-12"
              + labels                 = (known after apply)
              + provisioned_iops       = (known after apply)
              + provisioned_throughput = (known after apply)
              + resource_policies      = (known after apply)
              + size                   = (known after apply)
              + snapshot               = (known after apply)
              + type                   = (known after apply)
            }
        }

      + confidential_instance_config (known after apply)
      + guest_accelerator (known after apply)

      + network_interface {
          + internal_ipv6_prefix_length = (known after apply)
          + ipv6_access_type            = (known after apply)
          + ipv6_address                = (known after apply)
          + name                        = (known after apply)
          + network                     = (known after apply)
          + network_attachment          = (known after apply)
          + network_ip                  = (known after apply)
          + stack_type                  = (known after apply)
          + subnetwork                  = (known after apply)
          + subnetwork_project          = (known after apply)

          + access_config {
              + nat_ip       = (known after apply)
              + network_tier = (known after apply)
            }
        }

      + reservation_affinity (known after apply)
      + scheduling (known after apply)
    }

  # module.gcp_foundation.google_compute_network.vpc_network will be created
  + resource "google_compute_network" "vpc_network" {
      + auto_create_subnetworks                   = false
      + bgp_always_compare_med                    = (known after apply)
      + bgp_best_path_selection_mode              = (known after apply)
      + bgp_inter_region_cost                     = (known after apply)
      + delete_default_routes_on_create           = false
      + gateway_ipv4                              = (known after apply)
      + id                                        = (known after apply)
      + internal_ipv6_range                       = (known after apply)
      + mtu                                       = (known after apply)
      + name                                      = "foundation-vpc"
      + network_firewall_policy_enforcement_order = "AFTER_CLASSIC_FIREWALL"
      + network_id                                = (known after apply)
      + numeric_id                                = (known after apply)
      + project                                   = "cloud-infra-foundation"
      + routing_mode                              = (known after apply)
      + self_link                                 = (known after apply)
    }

  # module.gcp_foundation.google_compute_subnetwork.default will be created
  + resource "google_compute_subnetwork" "default" {
      + creation_timestamp         = (known after apply)
      + enable_flow_logs           = (known after apply)
      + external_ipv6_prefix       = (known after apply)
      + fingerprint                = (known after apply)
      + gateway_address            = (known after apply)
      + id                         = (known after apply)
      + internal_ipv6_prefix       = (known after apply)
      + ip_cidr_range              = "10.0.1.0/24"
      + ipv6_cidr_range            = (known after apply)
      + ipv6_gce_endpoint          = (known after apply)
      + name                       = "foundation-vpc-subnet"
      + network                    = (known after apply)
      + private_ip_google_access   = (known after apply)
      + private_ipv6_google_access = (known after apply)
      + project                    = "cloud-infra-foundation"
      + purpose                    = (known after apply)
      + region                     = "europe-west1"
      + self_link                  = (known after apply)
      + stack_type                 = (known after apply)
      + state                      = (known after apply)
      + subnetwork_id              = (known after apply)

      + secondary_ip_range (known after apply)
    }

  # module.gcp_foundation.google_dns_managed_zone.default will be created
  + resource "google_dns_managed_zone" "default" {
      + creation_time    = (known after apply)
      + description      = "DNS zone for cloud-infra-foundation"
      + dns_name         = "kiowy.com."
      + effective_labels = {
          + "goog-terraform-provisioned" = "true"
        }
      + force_destroy    = false
      + id               = (known after apply)
      + managed_zone_id  = (known after apply)
      + name             = "foundation-zone"
      + name_servers     = (known after apply)
      + project          = "cloud-infra-foundation"
      + terraform_labels = {
          + "goog-terraform-provisioned" = "true"
        }
      + visibility       = "public"

      + cloud_logging_config (known after apply)
      + dnssec_config (known after apply)
    }

  # module.gcp_foundation.google_dns_record_set.default will be created
  + resource "google_dns_record_set" "default" {
      + id           = (known after apply)
      + managed_zone = "foundation-zone"
      + name         = "app.kiowy.com."
      + project      = "cloud-infra-foundation"
      + rrdatas      = (known after apply)
      + ttl          = 300
      + type         = "A"
    }

  # module.gcp_foundation.google_service_networking_connection.private_vpc_connection will be created
  + resource "google_service_networking_connection" "private_vpc_connection" {
      + id                      = (known after apply)
      + network                 = (known after apply)
      + peering                 = (known after apply)
      + reserved_peering_ranges = [
          + "foundation-vpc-private-ip",
        ]
      + service                 = "servicenetworking.googleapis.com"
    }

  # module.gcp_foundation.google_sql_database_instance.instance will be created
  + resource "google_sql_database_instance" "instance" {
      + available_maintenance_versions = (known after apply)
      + connection_name                = (known after apply)
      + database_version               = "POSTGRES_15"
      + deletion_protection            = false
      + dns_name                       = (known after apply)
      + dns_names                      = (known after apply)
      + encryption_key_name            = (known after apply)
      + first_ip_address               = (known after apply)
      + id                             = (known after apply)
      + instance_type                  = (known after apply)
      + ip_address                     = (known after apply)
      + maintenance_version            = (known after apply)
      + master_instance_name           = (known after apply)
      + name                           = "foundation-postgres"
      + node_count                     = (known after apply)
      + private_ip_address             = (known after apply)
      + project                        = "cloud-infra-foundation"
      + psc_service_attachment_link    = (known after apply)
      + public_ip_address              = (known after apply)
      + region                         = "europe-west1"
      + replica_names                  = (known after apply)
      + self_link                      = (known after apply)
      + server_ca_cert                 = (sensitive value)
      + service_account_email_address  = (known after apply)

      + replica_configuration (known after apply)
      + replication_cluster (known after apply)

      + settings {
          + activation_policy           = "ALWAYS"
          + availability_type           = "ZONAL"
          + connector_enforcement       = (known after apply)
          + disk_autoresize             = true
          + disk_autoresize_limit       = 0
          + disk_size                   = (known after apply)
          + disk_type                   = (known after apply)
          + edition                     = (known after apply)
          + effective_availability_type = (known after apply)
          + pricing_plan                = "PER_USE"
          + tier                        = "db-f1-micro"
          + user_labels                 = (known after apply)
          + version                     = (known after apply)

          + backup_configuration (known after apply)
          + connection_pool_config (known after apply)
          + data_cache_config (known after apply)
          + insights_config (known after apply)

          + ip_configuration {
              + ipv4_enabled    = false
              + private_network = (known after apply)
              + server_ca_mode  = (known after apply)
              + ssl_mode        = (known after apply)
            }

          + location_preference (known after apply)
        }
    }

Plan: 9 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + db_private_ip   = (known after apply)
  + dns_record      = "app.kiowy.com."
  + vm_external_ips = [
      + (known after apply),
      + (known after apply),
    ]
  + vpc_id          = (known after apply)
```

</details>

<details>
<summary>AWS Terraform Plan (15 resources)</summary>

```text
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.aws_foundation.aws_db_instance.default will be created
  + resource "aws_db_instance" "default" {
      + allocated_storage      = 20
      + db_name                = "foundationdb"
      + db_subnet_group_name   = "foundation-db-subnet-group"
      + engine                 = "postgres"
      + engine_version         = "15"
      + identifier             = "foundation-postgres"
      + instance_class         = "db.t3.micro"
      + publicly_accessible    = false
      + skip_final_snapshot    = true
      + storage_type           = "gp3"
      + username               = "postgres"
      # (50+ attributes known after apply)
    }

  # module.aws_foundation.aws_db_subnet_group.default will be created
  + resource "aws_db_subnet_group" "default" {
      + name = "foundation-db-subnet-group"
    }

  # module.aws_foundation.aws_instance.web[0] will be created
  + resource "aws_instance" "web" {
      + ami           = "ami-0123456789abcdef0"
      + instance_type = "t3.micro"
      + tags          = {
          + "Name" = "app-vm-1"
        }
    }

  # module.aws_foundation.aws_instance.web[1] will be created
  + resource "aws_instance" "web" {
      + ami           = "ami-0123456789abcdef0"
      + instance_type = "t3.micro"
      + tags          = {
          + "Name" = "app-vm-2"
        }
    }

  # module.aws_foundation.aws_internet_gateway.gw will be created
  + resource "aws_internet_gateway" "gw" {
      + tags = {
          + "Name" = "foundation-igw"
        }
    }

  # module.aws_foundation.aws_route53_record.app will be created
  + resource "aws_route53_record" "app" {
      + name = "app.kiowy.com"
      + ttl  = 300
      + type = "A"
    }

  # module.aws_foundation.aws_route53_zone.primary will be created
  + resource "aws_route53_zone" "primary" {
      + name = "kiowy.com"
    }

  # module.aws_foundation.aws_route_table.public will be created
  + resource "aws_route_table" "public" {
      + tags = {
          + "Name" = "foundation-public-rt"
        }
    }

  # module.aws_foundation.aws_route_table_association.public[0] will be created
  # module.aws_foundation.aws_route_table_association.public[1] will be created

  # module.aws_foundation.aws_subnet.private[0] will be created
  + resource "aws_subnet" "private" {
      + availability_zone = "eu-west-3a"
      + cidr_block        = "10.0.10.0/24"
    }

  # module.aws_foundation.aws_subnet.private[1] will be created
  + resource "aws_subnet" "private" {
      + availability_zone = "eu-west-3b"
      + cidr_block        = "10.0.11.0/24"
    }

  # module.aws_foundation.aws_subnet.public[0] will be created
  + resource "aws_subnet" "public" {
      + availability_zone = "eu-west-3a"
      + cidr_block        = "10.0.1.0/24"
    }

  # module.aws_foundation.aws_subnet.public[1] will be created
  + resource "aws_subnet" "public" {
      + availability_zone = "eu-west-3b"
      + cidr_block        = "10.0.2.0/24"
    }

  # module.aws_foundation.aws_vpc.main will be created
  + resource "aws_vpc" "main" {
      + cidr_block = "10.0.0.0/16"
      + tags       = {
          + "Name" = "foundation-vpc"
        }
    }

Plan: 15 to add, 0 to change, 0 to destroy.
```

</details>