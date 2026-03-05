# 为现有 ONS 实例创建 Topic 和 Group

此 Terraform 示例用于**在已存在的阿里云 ONS (RocketMQ) 实例上创建一个或多个 Topic 和 Group**。  
它调用 `ons_instance` 模块，仅执行 Topic 和 Group 创建操作，**不会创建新的 ONS 实例**。

## 使用方法

1. 确保已存在一个 ONS 实例（例如 `ons-xxxxxxxx`）
2. 配置变量（通过 `terraform.tfvars` 或命令行）：
   ```hcl
   ons_instance_id = "ons-xxxxxxxx"
   topic_definitions = {
     test_topic = {
       message_type = 0
       remark       = "测试Topic"
     }
     order_topic = {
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
   ```
3. 执行以下命令：
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. 清理资源（仅删除 Topic 和 Group，不影响 ONS 实例）：
   ```bash
   terraform destroy
   ```

> ⚠️ **注意**：此操作**不会删除或修改 ONS 实例本身**，仅管理其下的 Topic 和 Group。

## 要求

| 名称 | 版本 |
|------|------|
| Terraform | >= 1.5.6 |

## 提供商

| 名称 | 版本 |
|------|------|
| alibabacloudstack | >= 3.18.24, < 3.19.0 |

## 模块依赖

| 模块名称 | 来源路径 |
|----------|----------|
| `ons_instance` | `../../modules/ons_instance` |

## 输入变量

| 名称 | 描述 | 类型 | 默认值 | 必需 |
|------|------|------|--------|------|
| `ons_instance_id` | **已存在的 ONS 实例 ID** | `string` | - | 是 |
| `topic_definitions` | Topic 名称到配置的映射（格式：`{ topic_name = { message_type = 0, remark = "" } }`） | `map(map(string))` | `{}` | 否 |
| `group_definitions` | Group ID 到配置的映射（格式：`{ "GID_xxx" = { remark = "" } }`） | `map(map(string))` | `{}` | 否 |

> 💡 **message_type 支持值**：`0`（普通），`1`（顺序）

## 输出变量

| 名称 | 描述 |
|------|------|
| `ons_instance_id` | 所操作的 ONS 实例 ID |
| `ons_instance_name` | 所操作的 ONS 实例名称 |
| `ons_topic_names` | 实际创建的 Topic 名称列表 |
| `ons_group_ids` | 实际创建的 Group ID 列表 |

## 注意事项

- 此示例**假设 ONS 实例已存在**，如果 `ons_instance_id` 对应的实例不存在，Terraform 将报错。
- 删除资源（`terraform destroy`）**仅删除通过本配置创建的 Topic 和 Group**，不会影响 ONS 实例或其他资源。
- Group ID 必须以 `GID_` 或 `GID-` 开头。
- Topic 名称必须为 3-64 个字符，可包含字母、数字、连字符(-)、下划线(_)和正斜杠(/)。
- Topic 名称不能以 'GID' 或 'CID' 开头。

## 参考

- [ONS Topic 管理文档](https://help.aliyun.com/document_detail/29532.html)
- [alibabacloudstack_ons_topic 资源](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_topic)
- [alibabacloudstack_ons_group 资源](https://registry.terraform.io/providers/aliyun/alibabacloudstack/latest/docs/resources/ons_group)
