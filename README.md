
# Harbor Private Registry with SSL (Certbot) & Kubernetes Deployment

A production-ready starter repo to deploy **Harbor** (private container registry) over **HTTPS** using **Let’s Encrypt (Certbot)**, push images with a **Robot Account**, and deploy them to a **Kubernetes** cluster via an **image pull secret**.

> ✅ Works great for home labs and production. Follow the **Quickstart** below, or dive into the scripts.

---

## 📦 Repo Structure

```
.
├── README.md                # This guide
├── .gitignore
├── .env.example             # Copy to .env and fill in values
├── LICENSE                  # MIT by default
├── docs/
│   ├── ARCHITECTURE.md
│   └── TROUBLESHOOTING.md
├── harbor/
│   ├── harbor.yml.sample    # Minimal Harbor config (edit as needed)
│   └── download_harbor.sh   # Download specific Harbor offline installer
├── k8s/
│   ├── README.md            # K8s usage and commands
│   ├── namespace.yaml       # Namespace for the demo app
│   └── nginx-deploy.yaml    # Deployment + Service using Harbor image & pull secret
└── scripts/
    ├── get_cert_standalone.sh  # Issue Let's Encrypt cert via standalone
    ├── install_harbor.sh       # Install & start Harbor using your cert
    ├── harbor_cert_renew.sh    # Safe renewal with Harbor nginx stop/start
    ├── push_sample_image.sh    # Push nginx:latest to Harbor
    └── create_k8s_secret.sh    # Create docker-registry secret in K8s
```

---

## 🚀 Quickstart

> **Prerequisites**
>
> - A domain (e.g., `registry.example.com`) with an **A record** pointing to your server **Public IP**
> - **Ports 80 & 443** open to the internet
> - **Docker** + **Docker Compose plugin** installed on the Harbor host
> - **kubectl** configured for your cluster

1) **Copy env template and edit**

```bash
cp .env.example .env
vim .env
```

2) **Obtain SSL cert (standalone mode)**

```bash
sudo ./scripts/get_cert_standalone.sh
```

3) **Download & install Harbor**

```bash
./harbor/download_harbor.sh
sudo ./scripts/install_harbor.sh
```

4) **Login to Harbor UI**

- URL: `https://$DOMAIN`
- User: `admin`
- Pass: the one you set in Harbor UI or in `harbor.yml`

Create a **project** (e.g., `library`) and a **Robot Account** with push/pull permissions. Copy the **robot username** and **token** and place them in `.env`.

5) **Push a sample image**

```bash
./scripts/push_sample_image.sh
```

6) **Create K8s namespace & pull secret; deploy app**

```bash
kubectl apply -f k8s/namespace.yaml
./scripts/create_k8s_secret.sh
kubectl apply -f k8s/nginx-deploy.yaml
```

7) **Verify**

```bash
kubectl get pods -n $NAMESPACE
kubectl get svc -n $NAMESPACE
```

Access the app via `NODE_IP:$NODEPORT`.

---

## 🔁 Certificate Auto-Renew

Use the included `scripts/harbor_cert_renew.sh` via cron to renew Let’s Encrypt certificates safely (stops Harbor’s nginx briefly to free ports 80/443).

---

## 📚 Documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)
- [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md)

---

## 📝 License

MIT — see [`LICENSE`](LICENSE).

---

## 🤝 Contributing

Issues and PRs are welcome. Please keep scripts idempotent and configurable via `.env`.

