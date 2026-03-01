#!/bin/bash

# ─────────────────────────────────────────────────────────────
# 02_create_firewall_rule.sh
# Creates a firewall rule that allows HTTP (port 80) and SSH (port 22)
# traffic into any VM that has the tag: web-server-tag
# ─────────────────────────────────────────────────────────────

PROJECT_ID="akshay-mtech-cloud-2026"
gcloud config set project $PROJECT_ID

echo "Creating firewall rule: allow-http-ssh"

gcloud compute firewall-rules create allow-http-ssh \
    --direction=INGRESS \
    --priority=1000 \
    --action=ALLOW \
    --rules=tcp:22,tcp:80 \
    --source-ranges=0.0.0.0/0 \
    --target-tags=web-server-tag \
    --description="Allow HTTP and SSH traffic from anywhere to VMs tagged web-server-tag"

echo "Done. Current firewall rules:"
gcloud compute firewall-rules list
