#!/bin/bash

# ─────────────────────────────────────────────────────────────
# 01_create_service_account.sh
# Creates the IAM service account that will be attached to the VM.
# Run this first before any other script.
# ─────────────────────────────────────────────────────────────

# Set your project ID here
PROJECT_ID="akshay-mtech-cloud-2026"

echo "Setting active project to: $PROJECT_ID"
gcloud config set project $PROJECT_ID

echo "Enabling required GCP APIs..."
gcloud services enable compute.googleapis.com
gcloud services enable iam.googleapis.com

echo "Creating service account: vm-assignment-badge"
gcloud iam service-accounts create vm-assignment-badge \
    --display-name="VM Assignment Badge" \
    --description="Service account attached to VMs in the instance group"

echo "Done. Service account created:"
gcloud iam service-accounts list
