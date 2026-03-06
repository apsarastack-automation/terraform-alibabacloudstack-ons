terraform {
  required_version = ">= 1.5.6"
  required_providers {
    alibabacloudstack = {
      source  = "aliyun/alibabacloudstack"
      version = ">= 3.18.25, < 3.19.0"
    }
  }
}
