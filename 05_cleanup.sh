#!/bin/bash

# ─────────────────────────────────────────────────────────────
# 05_cleanup.sh
# Deletes everything created in this assignment to stop GCP billing.
#
# IMPORTANT: Always delete the instance GROUP, not just the VM.
# If you delete only the VM, the group will auto-recreate it
# and your credits will keep getting used.
# ─────────────────────────────────────────────────────────────

PROJECT_ID="akshay-mtech-cloud-2026"
ZONE="us-central1-a"

gcloud config set project $PROJECT_ID

echo "WARNING: This will delete the instance group and all VMs inside it."
read -p "Are you sure? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Cancelled."
    exit 0
fi

echo "Deleting instance group: web-server-group"
gcloud compute instance-groups managed delete web-server-group \
    --zone=$ZONE \
    --quiet

echo "Deleting instance template: web-server-template"
gcloud compute instance-templates delete web-server-template \
    --quiet

echo "Deleting firewall rule: allow-http-ssh"
gcloud compute firewall-rules delete allow-http-ssh \
    --quiet

echo ""
echo "All resources deleted. GCP billing for this assignment has stopped."
