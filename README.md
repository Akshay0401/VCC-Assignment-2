# GCP VM Auto-Scaling and Security — Assignment

This repository contains all scripts used for the Cloud Computing assignment at IIT Jodhpur (M.Tech AI, 2025-2027).

The assignment sets up a Virtual Machine on Google Cloud Platform with:
- IAM service account for access control
- Firewall rules to allow only HTTP and SSH traffic
- An instance template defining how each VM is built
- A managed instance group with auto-scaling (min=1, max=3, scale at 60% CPU)

---

## Files in this repo

| File | What it does |
|------|-------------|
| `startup.sh` | Runs on each VM when it first boots. Installs Apache and creates a hello page. |
| `scripts/01_create_service_account.sh` | Creates the IAM service account (vm-assignment-badge) |
| `scripts/02_create_firewall_rule.sh` | Creates the firewall rule allowing ports 22 and 80 |
| `scripts/03_create_instance_template.sh` | Creates the VM template (E2 Micro, Debian, with startup script) |
| `scripts/04_create_instance_group.sh` | Creates the managed instance group and sets up auto-scaling |
| `scripts/05_cleanup.sh` | Deletes everything at the end to stop GCP billing |

---

## How to use these scripts

### Step 1 — Prerequisites
- Install Google Cloud SDK: https://cloud.google.com/sdk/docs/install
- Log in: `gcloud auth login`
- Create a GCP project and note the Project ID

### Step 2 — Update the Project ID
Open each script and replace `akshay-mtech-cloud-2026` with your actual GCP Project ID.

### Step 3 — Run scripts in order
```bash
# Make scripts executable
chmod +x scripts/*.sh startup.sh

# Run in order
bash scripts/01_create_service_account.sh
bash scripts/02_create_firewall_rule.sh
bash scripts/03_create_instance_template.sh
bash scripts/04_create_instance_group.sh
```

### Step 4 — Verify
After the instance group is created, go to:
- GCP Console → Compute Engine → VM Instances
- Copy the External IP of the running VM
- Open it in a browser — you should see the Hello page

### Step 5 — Clean up after testing
```bash
bash scripts/05_cleanup.sh
```
This deletes the instance group (and all VMs inside it), the template, and the firewall rule.

---

## Auto-scaling settings used

- Minimum instances: 1
- Maximum instances: 3
- Scale-up trigger: CPU utilization above 60%
- Cool-down period: 60 seconds

---

## Important note about deleting VMs

Do NOT try to delete individual VMs directly from the VM Instances page. The instance group will automatically recreate them (because of the min=1 rule) and your GCP credits will keep getting used.

Always run `05_cleanup.sh` or delete the entire instance group from the GCP Console to properly stop everything.

---

## Course info
IIT Jodhpur — Executive M.Tech in Artificial Intelligence (2025–2027)  
Submitted by: Akshay Dhull
