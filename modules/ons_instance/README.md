# Alibaba Cloud ONS (RocketMQ) Terraform Module

This module manages Alibaba Cloud ONS (RocketMQ) instances, topics, and groups on Alibaba Cloud Stack.

## Supported Resources

* [alibabacloudstack_ons_instance](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_instance)
* [alibabacloudstack_ons_topic](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_topic)
* [alibabacloudstack_ons_group](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_group)

## Usage Examples

### Scenario 1: Create a new ONS instance with topics and groups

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
    "GID_consumer2" = {
      remark = "Consumer group 2"
    }
  }
}
```

### Scenario 2: Create topics and groups for an existing ONS instance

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

  group_definitions = {
    "GID_new_group" = {
      remark = "New group"
    }
  }
}
```

> ⚠️ **Key Constraints**:
> - `ons_instance_id` and `name` are **mutually exclusive**: exactly one must be set.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.6 |

## Providers

| Name | Version |
|------|---------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| **ons_instance_id** | **ID of an existing ONS instance. If set, no new instance will be created, and `name` is ignored.** | `string` | `""` | No |
| **name** | **Name for a new ONS instance. Used only when `ons_instance_id` is not set.** | `string` | `""` | No |
| remark | Remark for the ONS instance | `string` | `""` | No |
| tps_receive_max | Maximum TPS for receiving messages | `number` | `500` | No |
| tps_send_max | Maximum TPS for sending messages | `number` | `500` | No |
| topic_capacity | Topic capacity of the ONS instance | `number` | `50` | No |
| cluster | Cluster name for the ONS instance | `string` | `"cluster1"` | No |
| independent_naming | Whether to use independent naming | `string` | `"true"` | No |
| topic_definitions | Map of topic names to configurations | `map(object)` | `{}` | No |
| group_definitions | Map of group IDs to configurations | `map(object)` | `{}` | No |

> 💡 **Mutual Exclusion Rules**:
> - `ons_instance_id` and `name`: choose exactly one.

## Output Values

| Name | Description |
|------|-------------|
| ons_instance_id | ID of the ONS instance (either newly created or pre-existing) |
| ons_instance_name | Name of the ONS instance |
| ons_topic_names | List of ONS topic names that were created |
| ons_group_ids | List of ONS group IDs that were created |

## Notes

* Group IDs must start with `GID_` or `GID-`.
* Topic names must be 3-64 characters in length and can contain letters, digits, hyphens (-), underscores (_), and forward slashes (/).
* Topic names cannot start with 'GID' or 'CID'.

## Reporting Issues

If you encounter any issues while using this module, please open an issue in the [provider repository](https://github.com/aliyun/terraform-provider-alibabacloudstack/issues/new).

> **Note**: Please do **not** open issues in this module's repository.

## Authors

Created and maintained by the Alibaba Cloud Terraform Team.

## License

MIT License. See LICENSE for details.

## References

* [Terraform Provider for Alibaba Cloud Stack (GitHub)](https://github.com/aliyun/terraform-provider-alibabacloudstack)
* [Terraform Provider Registry](https://registry.terraform.io/providers/aliyun/alibabacloudstack)
* [Provider Documentation](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs)
