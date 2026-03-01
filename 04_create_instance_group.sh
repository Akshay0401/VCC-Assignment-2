#!/bin/bash

# ─────────────────────────────────────────────────────────────
# 04_create_instance_group.sh
# Creates a Managed Instance Group using the template from step 3.
# Configures auto-scaling: min=1, max=3, scale when CPU > 60%
# ─────────────────────────────────────────────────────────────

PROJECT_ID="akshay-mtech-cloud-2026"
ZONE="us-central1-a"   # Change this to your preferred zone

gcloud config set project $PROJECT_ID

echo "Creating managed instance group: web-server-group"

gcloud compute instance-groups managed create web-server-group \
    --base-instance-name=web-server \
    --template=web-server-template \
    --size=1 \
    --zone=$ZONE \
    --description="Managed instance group with auto-scaling for web servers"

echo "Waiting for the group to be stable (first VM coming up)..."
gcloud compute instance-groups managed wait-until web-server-group \
    --stable \
    --zone=$ZONE

echo "Setting up auto-scaling policy..."

gcloud compute instance-groups managed set-autoscaling web-server-group \
    --zone=$ZONE \
    --min-num-replicas=1 \
    --max-num-replicas=3 \
    --target-cpu-utilization=0.60 \
    --cool-down-period=60 \
    --description="Scale up when CPU > 60%, scale down when CPU is low"

echo "Done. Instance group created with auto-scaling."
echo ""
echo "Current instances in group:"
gcloud compute instance-groups managed list-instances web-server-group \
    --zone=$ZONE
