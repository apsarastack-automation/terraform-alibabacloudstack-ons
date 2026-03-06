# ONS Instance with Topics and Groups

This example creates a new ONS (RocketMQ) instance with topics and groups.

## Usage

1. Configure variables (via `terraform.tfvars` or CLI):
   ```hcl
   instance_name     = "my-ons"
   tps_receive_max   = 1000
   tps_send_max      = 1000
   topic_capacity    = 100
   topic_definitions = {
     test_topic = {
       message_type = 0
       remark       = "Test topic"
     }
   }
   group_definitions = {
     "GID_test_group" = {
       remark = "Test group"
     }
   }
   ```
2. Run:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. Clean up:
   ```bash
   terraform destroy
   ```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.6 |

## Provider

| Name | Version |
|------|---------|
| alibabacloudstack | >= 3.18.25, < 3.19.0 |

## Module

| Name | Source | Version |
|------|--------|---------|
| ons_instance | ../../modules/ons_instance | n/a |

## Resources Managed

| Name | Type |
|------|------|
| ONS instance | alibabacloudstack_ons_instance |
| ONS topics | alibabacloudstack_ons_topic |
| ONS groups | alibabacloudstack_ons_group |

## Input Variables

| Name | Description | Type | Example | Required |
|------|-------------|------|--------|----------|
| instance_name | Name of the new ONS instance to create. | string | "tfons1" | Yes |
| remark | Remark for the ONS instance. | string | "Test instance" | No |
| tps_receive_max | Maximum TPS for receiving messages. | number | 500 | No |
| tps_send_max | Maximum TPS for sending messages. | number | 500 | No |
| topic_capacity | Topic capacity of the ONS instance. | number | 50 | No |
| topic_definitions | Map of topic names to configurations. | map(map(string)) | See below | No |
| group_definitions | Map of group IDs to configurations. | map(map(string)) | See below | No |

Example `topic_definitions`:
```hcl
{
  topic1 = {
    message_type = "0"
    remark       = "Normal topic"
  }
  topic2 = {
    message_type = "1"
    remark       = "Ordered topic"
  }
}
```

Example `group_definitions`:
```hcl
{
  "GID_consumer1" = {
    remark = "Consumer group 1"
  }
  "GID_consumer2" = {
    remark = "Consumer group 2"
  }
}
```

## Output Variables

| Name | Description |
|------|-------------|
| ons_instance_id | ID of the created ONS instance. |
| ons_instance_name | Name of the created ONS instance. |
| ons_topic_names | List of created topic names. |
| ons_group_ids | List of created group IDs. |

## Notes

- Group IDs must start with `GID_` or `GID-`.
- Topic names must be 3-64 characters and can contain letters, digits, hyphens (-), underscores (_), and forward slashes (/).
- Topic names cannot start with 'GID' or 'CID'.
