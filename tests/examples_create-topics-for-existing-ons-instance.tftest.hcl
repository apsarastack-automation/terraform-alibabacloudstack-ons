run "setup_ons_instance" {
  command = apply
  module {
    source = "../modules/ons_instance"
  }
  variables {
    name = "tfons-existing"
  }
}

run "validate" {
  command = apply
  module {
    source = "../examples/create-topics-for-existing-ons-instance"
  }
  variables {
    ons_instance_id = run.setup_ons_instance.ons_instance_id
    topic_definitions = {
      topic1 = {
        message_type = "0"
        remark       = "Topic 1"
      }
      topic2 = {
        message_type = "1"
        remark       = "Topic 2"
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

  assert {
    condition     = output.ons_instance_id != ""
    error_message = "ONS instance ID should not be empty."
  }

  assert {
    condition     = length(output.ons_topic_names) == 2
    error_message = "Exactly two topics should be created."
  }

  assert {
    condition     = length(output.ons_group_ids) == 2
    error_message = "Exactly two groups should be created."
  }
}
