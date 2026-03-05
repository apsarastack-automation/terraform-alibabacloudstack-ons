run "validate" {
  command = apply
  module {
    source = "../examples/create-ons-instance-with-topics"
  }
  variables {
    instance_name = "tfons-example"
    remark = "Test instance"
    topic_definitions = {
      test_topic = {
        message_type = "0"
        remark       = "Test topic"
      }
    }
    group_definitions = {
      "GID_test_group" = {
        remark = "Test group"
      }
    }
  }

  assert {
    condition     = output.ons_instance_id != ""
    error_message = "ONS instance ID should not be empty."
  }

  assert {
    condition     = output.ons_instance_name == "tfons-example"
    error_message = "ONS instance name should match the input."
  }

  assert {
    condition     = length(output.ons_topic_names) > 0
    error_message = "At least one ONS topic should be created."
  }

  assert {
    condition     = length(output.ons_group_ids) > 0
    error_message = "At least one ONS group should be created."
  }
}
