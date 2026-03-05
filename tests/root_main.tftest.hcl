run "validate" {
  command = apply
  module {
    source = "../"
  }
  variables {
    name        = "tfons"
    remark      = "Test ONS instance"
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
  }

  assert {
    condition     = output.ons_instance_id != ""
    error_message = "ONS instance ID should not be empty."
  }

  assert {
    condition     = output.ons_instance_name == "tfons"
    error_message = "ONS instance name should match the input."
  }

  assert {
    condition     = length(output.ons_topic_names) == 1
    error_message = "Exactly one topic should be created."
  }

  assert {
    condition     = length(output.ons_group_ids) == 1
    error_message = "Exactly one group should be created."
  }
}
