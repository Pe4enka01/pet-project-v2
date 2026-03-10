# 🚀 Pet Project — DevOps Portfolio

A minimal Python Flask API fully wired up with a professional DevOps toolchain.  
Built to demonstrate skills for a **Junior DevOps** role.

---

## 🗂️ Project Structure

```
pet-project-v2/
├── app/
│   ├── app.py              # Flask API (/, /health, /metrics)
│   └── requirements.txt    # Pinned Python dependencies
├── terraform/
│   ├── main.tf             # Azure ACI resource definitions
│   ├── variables.tf        # Input variable declarations
│   ├── terraform.tfvars    # Your variable values (fill in!)
│   └── outputs.tf          # App URL and IP outputs
├── monitoring/
│   └── prometheus.yml      # Prometheus scrape configuration
├── .github/
│   └── workflows/
│       └── ci-cd.yml       # GitHub Actions pipeline
├── Dockerfile              # Multi-stage Docker build
├── .dockerignore
├── docker-compose.yml      # Local dev: app + Prometheus + Grafana
├── .env.example            # Environment variable template
├── .gitignore
└── README.md
```

---

## ⚙️ Tech Stack

| Layer | Tool | Purpose |
|---|---|---|
| App | Python + Flask | REST API to containerize |
| Container | Docker (multi-stage) | Build lightweight production image |
| Local Dev | Docker Compose | Run app + monitoring stack locally |
| CI/CD | GitHub Actions | Automate test → build → deploy |
| Registry | GitHub Container Registry (GHCR) | Store Docker images for free |
| Infrastructure | Terraform | Deploy to Azure as code |
| Cloud | Azure ACI | Run containers without managing VMs |
| Monitoring | Prometheus + Grafana | Metrics collection and dashboards |

---

## 🛠️ Getting Started

### 1. Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Terraform](https://developer.hashicorp.com/terraform/install) (`brew install terraform`)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) (`brew install azure-cli`)
- A GitHub account

### 2. Run locally with Docker Compose

```bash
# Copy and fill in your environment variables
cp .env.example .env

# Start the full stack (app + Prometheus + Grafana)
docker compose up --build
```

Then open:
- **App** → http://localhost:5000
- **Health check** → http://localhost:5000/health
- **Metrics** → http://localhost:5000/metrics
- **Prometheus** → http://localhost:9090
- **Grafana** → http://localhost:3000 (user: `admin` / pass: `admin`)

### 3. Run only the app with Docker

```bash
docker build -t pet-project-app .
docker run -p 5000:5000 pet-project-app
```

---

## 🔐 GitHub Actions Secrets to Configure

Go to your repo → **Settings → Secrets and variables → Actions** and add:

| Secret | Description |
|---|---|
| `ARM_CLIENT_ID` | Azure Service Principal App ID |
| `ARM_CLIENT_SECRET` | Azure Service Principal Secret |
| `ARM_SUBSCRIPTION_ID` | Your Azure Subscription ID |
| `ARM_TENANT_ID` | Your Azure Tenant ID |
| `AZURE_CREDENTIALS` | Full JSON from `az ad sp create-for-rbac` |

To generate your Azure credentials:
```bash
az ad sp create-for-rbac --name "pet-project-sp" \
  --role Contributor \
  --scopes /subscriptions/YOUR_SUBSCRIPTION_ID \
  --sdk-auth
```

---

## 📦 CI/CD Pipeline

The pipeline in `.github/workflows/ci-cd.yml` runs automatically on every push to `main`:

```
push to main
     │
     ▼
[Job 1] Test ──── runs Python tests
     │ (pass)
     ▼
[Job 2] Build & Push ──── builds Docker image → pushes to GHCR
     │ (success)
     ▼
[Job 3] Deploy ──── terraform plan + apply → deploys to Azure ACI
```

> 💡 Job 3 uses a **GitHub Environment** called `production` — set this up in  
> Settings → Environments to require manual approval before deploy.

---

## 🌍 Terraform — Deploy to Azure

```bash
cd terraform/

# Edit terraform.tfvars — set your github_owner and environment
terraform init
terraform plan
terraform apply
```

After apply, the output will print your app's public URL.

---

## 📊 Monitoring

Prometheus scrapes the `/metrics` endpoint every 15 seconds.

To visualise in Grafana:
1. Open http://localhost:3000 → Login (admin/admin)
2. Add a Prometheus data source → URL: `http://prometheus:9090`
3. Create a dashboard → Query: `app_request_count_total`

---

## 📝 Things to Add Next (Practice Ideas)

- [ ] Add unit tests with `pytest` and wire them into the pipeline
- [ ] Add Terraform remote state backend (Azure Blob Storage)
- [ ] Add a staging environment and promote from staging → prod
- [ ] Set up Grafana alerting rules
- [ ] Add a `Makefile` with shortcuts (`make build`, `make deploy`, etc.)
- [ ] Enable branch protection rules on `main`
