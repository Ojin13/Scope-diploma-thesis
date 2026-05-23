# Google Cloud Run Setup Guide

This document explains how to set up Google Cloud infrastructure for deploying the Scope API to Cloud Run via GitHub Actions.

## Overview

The deployment pipeline works as follows:
1. Push code to `main` branch
2. GitHub Actions builds Docker image
3. Image is pushed to Google Artifact Registry
4. EF Core migrations run against Supabase
5. Cloud Run deploys the new image

## Prerequisites

- Google Cloud account with billing enabled
- `gcloud` CLI installed ([Install Guide](https://cloud.google.com/sdk/docs/install))
- GitHub repository with Actions enabled
- Firebase project (for authentication)
- Supabase project (for PostgreSQL database)

## Service Accounts Explained

This setup uses **two separate service accounts**:

### 1. Firebase Service Account (Runtime)
- **Purpose**: Used by your application at runtime
- **Permissions**: Firebase Admin SDK, Cloud Storage access
- **Created in**: Firebase Console → Project Settings → Service Accounts
- **Used for**: Verifying auth tokens, sending push notifications, uploading files to GCS

### 2. GitHub Actions Service Account (Deployment)
- **Purpose**: Used by CI/CD pipeline to deploy
- **Permissions**: Artifact Registry write, Cloud Run admin
- **Created in**: This guide (step 5)
- **Used for**: Pushing Docker images, deploying new Cloud Run revisions

## Setup Commands

### Step 1: Set Project ID

Store your GCP project ID in an environment variable for use in subsequent commands.

```bash
export PROJECT_ID="<gcp-project-id>"
```

### Step 2: Configure gcloud CLI

Point gcloud to your project. All subsequent commands will target this project.

```bash
gcloud config set project $PROJECT_ID
```

### Step 3: Enable Required APIs

Google Cloud APIs are disabled by default. Enable the services needed for deployment:

**Cloud Run API** - Allows creating and managing Cloud Run services
```bash
gcloud services enable run.googleapis.com
```

**Artifact Registry API** - Allows storing Docker images (replacement for Container Registry)
```bash
gcloud services enable artifactregistry.googleapis.com
```

**Cloud Build API** - Required for some Cloud Run operations
```bash
gcloud services enable cloudbuild.googleapis.com
```

### Step 4: Create Artifact Registry Repository

Artifact Registry stores your Docker images. Create a Docker-format repository in the same region as your other resources.

```bash
gcloud artifacts repositories create scope-api --repository-format=docker --location=europe-central2 --description="Scope API Docker images"
```

- `scope-api` - Repository name (referenced in GitHub Actions workflow)
- `--repository-format=docker` - This repo stores Docker images
- `--location=europe-central2` - Same region as Cloud Run and GCS bucket for low latency

**Verify it was created:**
```bash
gcloud artifacts repositories list --location=europe-central2
```

### Step 5: Create GitHub Actions Service Account

Create a dedicated service account for GitHub Actions. Using a dedicated account (vs your personal account) follows the principle of least privilege.

```bash
gcloud iam service-accounts create github-actions-deployer --display-name="GitHub Actions Deployer"
```

### Step 6: Grant IAM Roles

Grant the minimum permissions needed for deployment:

**Cloud Run Admin** - Create and update Cloud Run services
```bash
gcloud projects add-iam-policy-binding $PROJECT_ID --member="serviceAccount:github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com" --role="roles/run.admin"
```

**Artifact Registry Repository Admin** - Push Docker images and manage cleanup policies
```bash
gcloud projects add-iam-policy-binding $PROJECT_ID --member="serviceAccount:github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com" --role="roles/artifactregistry.repoAdmin"
```

**Service Account User** - Allows the deployer to act as the default compute service account (required by Cloud Run)
```bash
gcloud projects add-iam-policy-binding $PROJECT_ID --member="serviceAccount:github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com" --role="roles/iam.serviceAccountUser"
```

**Verify roles were assigned:**
```bash
gcloud projects get-iam-policy $PROJECT_ID --flatten="bindings[].members" --filter="bindings.members:github-actions-deployer@" --format="table(bindings.role)"
```



Expected output:
```
ROLE
roles/artifactregistry.repoAdmin
roles/iam.serviceAccountUser
roles/run.admin
```

### Step 7: Create Service Account Key

Generate a JSON key file for the service account. This key will be stored in GitHub Secrets.

```bash
gcloud iam service-accounts keys create github-actions-key.json --iam-account=github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com
```

**Warning**: This key grants deployment access. Never commit it to git.

### Step 8: Base64 Encode Service Account Keys

Both service account keys are stored as Base64-encoded strings for consistency.

| Secret | Format | Why |
|--------|--------|-----|
| `GCP_CREDENTIALS_B64` | Base64 | `google-github-actions/auth` auto-detects and decodes |
| `FIREBASE_SERVICE_ACCOUNT_B64` | Base64 | Our application code decodes it |

**Base64 encode GitHub Actions key:**
```bash
base64 -i github-actions-key.json | tr -d '\n' | pbcopy
```
This copies `GCP_CREDENTIALS_B64` to your clipboard.

**Base64 encode Firebase service account:**
```bash
base64 -i path/to/firebase_service_account.json | tr -d '\n' | pbcopy
```
This copies `FIREBASE_SERVICE_ACCOUNT_B64` to your clipboard.

### Step 9: Clean Up Local Key File

Delete the key file from your machine. It's now safely stored in GitHub Secrets.

```bash
rm github-actions-key.json
```

## Supabase Connection String

Use the **Session Pooler** connection string from Supabase (not Direct Connection).

**Why Session Pooler?**
- GitHub Actions runs on IPv4-only infrastructure
- Supabase Direct Connection requires IPv6 (or paid IPv4 add-on)
- Session Pooler works on IPv4 and supports EF Core migrations

**Get it from**: Supabase Dashboard → Settings → Database → Connection string → Session pooler → .NET

**Format** (single line, no line breaks):
```
User Id=postgres.xxxx;Password=YOUR-PASSWORD;Server=aws-0-eu-west-1.pooler.supabase.com;Port=5432;Database=postgres
```

## GitHub Secrets Configuration

Go to: **Repository → Settings → Secrets and variables → Actions → New repository secret**

| Secret Name | Description | Format |
|-------------|-------------|--------|
| `GCP_PROJECT_ID` | Your Google Cloud project ID | Plain text |
| `GCP_CREDENTIALS_B64` | GitHub Actions service account key (from step 8) | Base64 |
| `SUPABASE_CONNECTION_STRING` | PostgreSQL connection string from Supabase (Session Pooler) | Plain text |
| `FIREBASE_SERVICE_ACCOUNT_B64` | Firebase service account (from step 8) | Base64 |
| `GCS_BUCKET_NAME` | Cloud Storage bucket name | Plain text |
| `GEMINI_API_KEY` | Gemini Developer API key for Journal AI analysis | Plain text |
| `FIREBASE_PROJECT_ID` | Firebase project ID (for App Check) | Plain text |

## Deployment

### Automatic Deployment
Push to `main` branch triggers deployment automatically:
```bash
git push origin main
```

### Manual Deployment
Trigger from GitHub UI: **Repository → Actions → Deploy to Cloud Run → Run workflow**

### First Deployment
The first deployment creates the Cloud Run service. Subsequent deployments create new revisions.

## Verification

After deployment, verify everything works:

**Check Cloud Run service:**
```bash
gcloud run services describe scope-api --region=europe-central2
```

**Get service URL:**
```bash
gcloud run services describe scope-api --region=europe-central2 --format="value(status.url)"
```

**Check logs:**
```bash
gcloud run logs read scope-api --region=europe-central2 --limit=50
```

## Troubleshooting

### "Permission denied" errors
- Verify the service account has all three roles (step 6)
- Check you're using the correct project ID

### "Repository not found" errors
- Verify Artifact Registry repository exists (step 4)
- Check region matches in workflow file and repository

### Deployment timeout
- Check Cloud Run logs for application startup errors
- Verify environment variables are set correctly

### Migration failures
- Check Supabase connection string is correct
- Verify database is accessible from GitHub Actions (not IP-restricted)
- **Important**: Use Supabase Session Pooler (port 5432), not Direct Connection. GitHub Actions is IPv4-only and Direct Connection requires IPv6 or paid IPv4 add-on

## Architecture Diagram

```
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│  GitHub Repo    │────▶│  GitHub Actions  │────▶│ Artifact        │
│  (main branch)  │     │  (build & push)  │     │ Registry        │
└─────────────────┘     └──────────────────┘     └────────┬────────┘
                                │                         │
                                │ migrations              │ docker pull
                                ▼                         ▼
                        ┌──────────────────┐     ┌─────────────────┐
                        │  Supabase        │◀────│  Cloud Run      │
                        │  (PostgreSQL)    │     │  (scope-api)    │
                        └──────────────────┘     └────────┬────────┘
                                                          │
                                                          ▼
                                                 ┌─────────────────┐
                                                 │  Cloud Storage  │
                                                 │  (files/images) │
                                                 └─────────────────┘
```

## Cost Considerations

- **Cloud Run**: Pay per request + compute time. Min instances = 0 means no cost when idle.
- **Artifact Registry**: ~$0.10/GB/month for storage
- **Cloud Storage**: ~$0.02/GB/month (europe-central2)
- **Egress**: Cross-region traffic costs money - keep everything in same region

## Security Notes

1. **Rotate keys periodically** - Delete and recreate service account keys every 90 days
2. **Least privilege** - Service accounts only have permissions they need
3. **No secrets in code** - All sensitive values in GitHub Secrets / environment variables
4. **Base64 is not encryption** - It's encoding for transport, not security

## Useful Commands Reference

```bash
# List all Cloud Run services
gcloud run services list

# View service details
gcloud run services describe scope-api --region=europe-central2

# View recent logs
gcloud run logs read scope-api --region=europe-central2 --limit=100

# List Artifact Registry images
gcloud artifacts docker images list europe-central2-docker.pkg.dev/$PROJECT_ID/scope-api

# View cleanup policies (automated cleanup is configured by the CI/CD pipeline)
gcloud artifacts repositories describe scope-api --location=europe-central2

# View service account keys
gcloud iam service-accounts keys list --iam-account=github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com

# Delete a service account key
gcloud iam service-accounts keys delete KEY_ID --iam-account=github-actions-deployer@$PROJECT_ID.iam.gserviceaccount.com
```
