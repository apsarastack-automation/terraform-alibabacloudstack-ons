# 阿里云 ONS (RocketMQ) Terraform 模块

该模块用于在阿里云 Stack 上管理 ONS (RocketMQ) 实例、Topic 和 Group。

## 支持资源

* [alibabacloudstack_ons_instance](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_instance)
* [alibabacloudstack_ons_topic](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_topic)
* [alibabacloudstack_ons_group](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_group)

## 使用方法

### 场景 1：创建新的 ONS 实例并配置 Topic 和 Group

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
    "GID_consumer2" = {
      remark = "消费者组2"
    }
  }
}
```

### 场景 2：为现有 ONS 实例创建 Topic 和 Group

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

  group_definitions = {
    "GID_new_group" = {
      remark = "新Group"
    }
  }
}
```

> ⚠️ **关键约束**：
> - `ons_instance_id` 和 `name` **必须设置且仅能设置一个**。

## 要求

| 名称 | 版本 |
|------|------|
| terraform | >= 1.5.6 |

## 提供商

| 名称 | 版本 |
|------|------|
| alibabacloudstack | >= 3.18.25, < 3.19.0 |

## 输入变量

| 名称 | 描述 | 类型 | 默认值 | 必需 |
|------|------|------|--------|------|
| **ons_instance_id** | **现有 ONS 实例的 ID。如果设置，则不会创建新实例，并忽略 `name`。** | `string` | `""` | 否 |
| **name** | **新 ONS 实例的名称。仅在 `ons_instance_id` 未设置时使用。** | `string` | `""` | 否 |
| remark | ONS 实例的备注 | `string` | `""` | 否 |
| tps_receive_max | 接收消息的最大 TPS | `number` | `500` | 否 |
| tps_send_max | 发送消息的最大 TPS | `number` | `500` | 否 |
| topic_capacity | ONS 实例的主题容量 | `number` | `50` | 否 |
| cluster | ONS 实例的集群名称 | `string` | `"cluster1"` | 否 |
| independent_naming | 是否使用独立命名 | `string` | `"true"` | 否 |
| topic_definitions | Topic 名称到其配置的映射 | `map(object)` | `{}` | 否 |
| group_definitions | Group ID 到其配置的映射 | `map(object)` | `{}` | 否 |

> 💡 **互斥规则**：
> - `ons_instance_id` 和 `name`：二选一

## 输出变量

| 名称 | 描述 |
|------|------|
| ons_instance_id | ONS 实例 ID（无论是新建还是已有） |
| ons_instance_name | ONS 实例名称 |
| ons_topic_names | 创建的 ONS Topic 名称列表 |
| ons_group_ids | 创建的 ONS Group ID 列表 |

## 注意事项

* Group ID 必须以 `GID_` 或 `GID-` 开头。
* Topic 名称必须为 3-64 个字符，可包含字母、数字、连字符(-)、下划线(_)和正斜杠(/)。
* Topic 名称不能以 'GID' 或 'CID' 开头。

## 提交问题

如果您在使用此模块时遇到任何问题，请提交 [provider issue](https://github.com/aliyun/terraform-provider-alibabacloudstack/issues/new) 并告知我们。

**注意：** 不建议在此仓库上提交 issue。

## 作者

由阿里云 Terraform 团队创建和维护

## 许可证

MIT 许可证。详情请参见 LICENSE。

## 参考

* [Terraform-Provider-Alibabacloudstack Github](https://github.com/aliyun/terraform-provider-alibabacloudstack)
* [Terraform-Provider-Alibabacloudstack Release](https://registry.terraform.io/providers/aliyun/alibabacloudstack)
* [Terraform-Provider-Alibabacloudstack 文档](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs)
