# 带 Topic 和 Group 的 ONS 实例

本示例用于创建一个新的 ONS (RocketMQ) 实例，并配置 Topic 和 Group。

## 使用方法

1. 通过 `terraform.tfvars` 或命令行配置变量：
   ```hcl
   instance_name     = "my-ons"
   tps_receive_max   = 1000
   tps_send_max      = 1000
   topic_capacity    = 100
   topic_definitions = {
     test_topic = {
       message_type = 0
       remark       = "测试Topic"
     }
   }
   group_definitions = {
     "GID_test_group" = {
       remark = "测试Group"
     }
   }
   ```
2. 执行以下命令：
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. 清理资源：
   ```bash
   terraform destroy
   ```

## 要求

| 名称 | 版本 |
|------|------|
| terraform | >= 1.5.6 |

## 提供商

| 名称 | 版本 |
|------|------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## 模块

| 名称 | 来源 | 版本 |
|------|------|------|
| ons_instance | ../../modules/ons_instance | n/a |

## 管理的资源

| 名称 | 类型 |
|------|------|
| ONS 实例 | alibabacloudstack_ons_instance |
| ONS Topic | alibabacloudstack_ons_topic |
| ONS Group | alibabacloudstack_ons_group |

## 输入变量

| 名称 | 描述 | 类型 | 示例值 | 必需 |
|------|------|------|--------|------|
| instance_name | 要创建的新 ONS 实例名称。 | string | "tfons1" | 是 |
| remark | ONS 实例的备注。 | string | "测试实例" | 否 |
| tps_receive_max | 接收消息的最大 TPS。 | number | 500 | 否 |
| tps_send_max | 发送消息的最大 TPS。 | number | 500 | 否 |
| topic_capacity | ONS 实例的主题容量。 | number | 50 | 否 |
| topic_definitions | Topic 名称到配置的映射。 | map(map(string)) | 见下方示例 | 否 |
| group_definitions | Group ID 到配置的映射。 | map(map(string)) | 见下方示例 | 否 |

`topic_definitions` 示例：
```hcl
{
  topic1 = {
    message_type = "0"
    remark       = "普通Topic"
  }
  topic2 = {
    message_type = "1"
    remark       = "顺序Topic"
  }
}
```

`group_definitions` 示例：
```hcl
{
  "GID_consumer1" = {
    remark = "消费者组1"
  }
  "GID_consumer2" = {
    remark = "消费者组2"
  }
}
```

## 输出变量

| 名称 | 描述 |
|------|------|
| ons_instance_id | 创建的 ONS 实例 ID。 |
| ons_instance_name | 创建的 ONS 实例名称。 |
| ons_topic_names | 创建的 Topic 名称列表。 |
| ons_group_ids | 创建的 Group ID 列表。 |

## 注意事项

- Group ID 必须以 `GID_` 或 `GID-` 开头。
- Topic 名称必须为 3-64 个字符，可包含字母、数字、连字符(-)、下划线(_)和正斜杠(/)。
- Topic 名称不能以 'GID' 或 'CID' 开头。
