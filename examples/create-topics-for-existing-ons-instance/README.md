# Create Topics and Groups for an Existing ONS Instance

This Terraform example **creates one or more topics and groups in an existing Alibaba Cloud ONS (RocketMQ) instance**.  
It invokes the `ons_instance` module to manage topics and groups only-**no new ONS instance will be created**.

## Usage

1. Ensure an ONS instance already exists (e.g., `ons-xxxxxxxx`).
2. Configure variables (via `terraform.tfvars` or command line):
   ```hcl
   ons_instance_id = "ons-xxxxxxxx"
   topic_definitions = {
     test_topic = {
       message_type = 0
       remark       = "Test topic"
     }
     order_topic = {
       message_type = 1
       remark       = "Order topic"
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
   ```
3. Run the following commands:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. Clean up resources (topics and groups only-ONS instance remains unaffected):
   ```bash
   terraform destroy
   ```

> ⚠️ **Note**: This operation **does not delete or modify the ONS instance itself**-it only manages topics and groups within it.

## Requirements

| Name | Version |
|------|---------|
| Terraform | >= 1.5.6 |

## Provider

| Name | Version |
|------|---------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## Module Dependency

| Module Name | Source Path |
|-------------|-------------|
| `ons_instance` | `../../modules/ons_instance` |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `ons_instance_id` | **ID of an existing ONS instance** | `string` | - | Yes |
| `topic_definitions` | Map of topic names to configurations (`{ topic_name = { message_type = 0, remark = "" } }`) | `map(map(string))` | `{}` | No |
| `group_definitions` | Map of group IDs to configurations (`{ "GID_xxx" = { remark = "" } }`) | `map(map(string))` | `{}` | No |

> 💡 **Supported message_type values**: `0` (normal), `1` (ordered)

## Output Values

| Name | Description |
|------|-------------|
| `ons_instance_id` | ID of the ONS instance being managed |
| `ons_instance_name` | Name of the ONS instance being managed |
| `ons_topic_names` | List of topic names that were actually created |
| `ons_group_ids` | List of group IDs that were actually created |

## Notes

- This example **assumes the ONS instance already exists**. If the specified `ons_instance_id` does not exist, Terraform will fail.
- Running `terraform destroy` **only deletes topics and groups created by this configuration**-it does not affect the ONS instance or other resources.
- Group IDs must start with `GID_` or `GID-`.
- Topic names must be 3-64 characters and can contain letters, digits, hyphens (-), underscores (_), and forward slashes (/).
- Topic names cannot start with 'GID' or 'CID'.

## References

- [ONS Topic Management Documentation](https://help.aliyun.com/document_detail/29532.html)
- [alibabacloudstack_ons_topic Resource](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_topic)
- [alibabacloudstack_ons_group Resource](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_group)
