#!/bin/bash

# ─────────────────────────────────────────────────────────────
# 03_create_instance_template.sh
# Creates the instance template that defines how each VM should be built.
# Uses E2 Micro (cheapest option, ~$7/month) to save GCP credits.
# Attaches the service account and firewall tag created in earlier steps.
# ─────────────────────────────────────────────────────────────

PROJECT_ID="akshay-mtech-cloud-2026"
gcloud config set project $PROJECT_ID

# The service account email follows this format:
# [service-account-name]@[project-id].iam.gserviceaccount.com
SERVICE_ACCOUNT="vm-assignment-badge@${PROJECT_ID}.iam.gserviceaccount.com"

echo "Creating instance template: web-server-template"

gcloud compute instance-templates create web-server-template \
    --machine-type=e2-micro \
    --image-family=debian-11 \
    --image-project=debian-cloud \
    --boot-disk-size=10GB \
    --tags=web-server-tag \
    --service-account=$SERVICE_ACCOUNT \
    --metadata-from-file=startup-script=startup.sh \
    --description="Template for web server VMs with auto-scaling"

echo "Done. Instance templates:"
gcloud compute instance-templates list
