# 阿里云 ONS (RocketMQ) Terraform 模块

该模块用于在阿里云 Stack 上创建 **ONS 实例、Topic 和 Group**。

## 功能特性

- 创建新的 ONS (RocketMQ) 实例
- 自动创建一个或多个 ONS Topic（通过 `topic_definitions` 定义）
- 自动创建一个或多个 ONS Group（通过 `group_definitions` 定义）
- 支持使用已有的 ONS 实例

> ⚠️ **注意**：本模块支持创建新 ONS 实例，也支持使用已有实例（通过 `ons_instance_id`）。

## 使用方法

### 基础用法：创建 ONS 实例并配置 Topic 和 Group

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
      remark       = "普通Topic"
    }
    topic2 = {
      message_type = 1
      remark       = "顺序Topic"
    }
  }

  group_definitions = {
    "GID_consumer1" = {
      remark = "消费者组1"
    }
  }
}
```

### 高级用法：使用已有 ONS 实例

```hcl
module "ons" {
  source = "./terraform-alibabacloudstack-ons"

  ons_instance_id = "existing-ons-id"

  topic_definitions = {
    new_topic = {
      message_type = 0
      remark       = "新Topic"
    }
  }
}
```

## 要求

| 名称 | 版本 |
|------|------|
| Terraform | >= 1.5.6 |

## 提供商

| 名称 | 版本 |
|------|------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## 输入变量

| 名称 | 描述 | 类型 | 默认值 | 必需 |
|------|------|------|--------|------|
| `ons_instance_id` | 已有 ONS 实例的 ID | `string` | `""` | 否 |
| `name` | ONS 实例名称 | `string` | `""` | 否 |
| `remark` | ONS 实例备注 | `string` | `""` | 否 |
| `tps_receive_max` | 接收消息的最大 TPS | `number` | `500` | 否 |
| `tps_send_max` | 发送消息的最大 TPS | `number` | `500` | 否 |
| `topic_capacity` | ONS 实例的主题容量 | `number` | `50` | 否 |
| `cluster` | ONS 实例的集群名称 | `string` | `"cluster1"` | 否 |
| `independent_naming` | 是否使用独立命名 | `string` | `"true"` | 否 |
| `topic_definitions` | Topic 名称到配置的映射 | `map(object)` | `{}` | 否 |
| `group_definitions` | Group ID 到配置的映射 | `map(object)` | `{}` | 否 |

> 💡 **互斥规则**：`ons_instance_id` 或 `name` 必须设置一个。

## 输出变量

| 名称 | 描述 |
|------|------|
| `ons_instance_id` | ONS 实例 ID |
| `ons_instance_name` | ONS 实例名称 |
| `ons_topic_names` | 创建的 Topic 名称列表 |
| `ons_group_ids` | 创建的 Group ID 列表 |

## 示例

更多使用场景请参见 [`examples/`](./examples) 目录：
- `create-ons-instance-with-topics` - 创建ONS实例并配置Topic和Group
- `create-topics-for-existing-ons-instance` - 为已有ONS实例创建Topic和Group

## 注意事项

- 本模块可以创建新 ONS 实例，也可以使用已有实例。
- Group ID 必须以 `GID_` 或 `GID-` 开头。
- Topic 名称必须为 3-64 个字符，可包含字母、数字、连字符(-)、下划线(_)和正斜杠(/)。
- Topic 名称不能以 'GID' 或 'CID' 开头。
