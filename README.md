# Alibaba Cloud ONS (RocketMQ) Terraform Module

This module creates an **ONS instance, topics, and groups** on Alibaba Cloud Stack.

## Features

- Creates a new ONS (RocketMQ) instance  
- Automatically creates one or more ONS topics (defined via `topic_definitions`)
- Automatically creates one or more ONS groups (defined via `group_definitions`)
- Supports using an existing ONS instance

> ⚠️ **Note**: This module supports both creating a new ONS instance and using an existing one (via `ons_instance_id`).

## Usage

### Basic Usage: Create ONS Instance with Topics and Groups

```hcl
module "ons" {
  source = "./terraform-alibabacloudstack-ons"

  name           = "my-ons-instance"
  remark         = "Terraform managed ONS instance"
  tps_receive_max = 1000
  tps_send_max    = 1000
  topic_capacity  = 100

  topic_definitions = {
    topic1 = {
      message_type = 0
      remark       = "Normal topic"
    }
    topic2 = {
      message_type = 1
      remark       = "Ordered topic"
    }
  }

  group_definitions = {
    "GID_consumer1" = {
      remark = "Consumer group 1"
    }
  }
}
```

### Advanced Usage: Use Existing ONS Instance

```hcl
module "ons" {
  source = "./terraform-alibabacloudstack-ons"

  ons_instance_id = "existing-ons-id"

  topic_definitions = {
    new_topic = {
      message_type = 0
      remark       = "New topic"
    }
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| Terraform | >= 1.5.6 |

## Provider

| Name | Version |
|------|---------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `ons_instance_id` | ID of an existing ONS instance | `string` | `""` | No |
| `name` | Name of the ONS instance | `string` | `""` | No |
| `remark` | Remark for the ONS instance | `string` | `""` | No |
| `tps_receive_max` | Maximum TPS for receiving messages | `number` | `500` | No |
| `tps_send_max` | Maximum TPS for sending messages | `number` | `500` | No |
| `topic_capacity` | Topic capacity of the ONS instance | `number` | `50` | No |
| `cluster` | Cluster name for the ONS instance | `string` | `"cluster1"` | No |
| `independent_naming` | Whether to use independent naming | `string` | `"true"` | No |
| `topic_definitions` | Map of topic names to configurations | `map(object)` | `{}` | No |
| `group_definitions` | Map of group IDs to configurations | `map(object)` | `{}` | No |

> 💡 **Mutual Exclusion Rule**: Either `ons_instance_id` or `name` must be set.

## Output Values

| Name | Description |
|------|-------------|
| `ons_instance_id` | ID of the ONS instance |
| `ons_instance_name` | Name of the ONS instance |
| `ons_topic_names` | List of created topic names |
| `ons_group_ids` | List of created group IDs |

## Examples

For more usage scenarios, see the [`examples/`](./examples) directory:
- `create-ons-instance-with-topics` - Create ONS instance with topics and groups
- `create-topics-for-existing-ons-instance` - Create topics and groups for existing ONS instance

## Notes

- This module can create a new ONS instance or use an existing one.
- Group IDs must start with `GID_` or `GID-`.
- Topic names must be 3-64 characters and can contain letters, digits, hyphens (-), underscores (_), and forward slashes (/).
- Topic names cannot start with 'GID' or 'CID'.
