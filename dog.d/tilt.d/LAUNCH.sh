#!/usr/bin/env bash
curl -LsSf https://astral.sh/uv/install.sh | sh
dnf install -y 'dnf-command(config-manager)'
dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo
dnf install -y gh

#set -e  # Exit immediately if any command fails

# --- Your setup commands here ---
#dnf update -y
#dnf install -y httpd
#dnf systemctl start httpd
# ----------------------------------

# Fetch Instance ID (using IMDSv2) and tag the instance as complete
#TOKEN=$(curl -s -X PUT "http://169.254.169" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
#INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)

#aws ec2 create-tags --resources "$INSTANCE_ID" --tags Key=SetupStatus,Value=Complete

#touch /completed
