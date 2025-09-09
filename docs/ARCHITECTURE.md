
# Architecture Overview

This stack sets up:

- **Harbor** (container registry) reachable at `https://$DOMAIN` over ports **80/443**.
- **Let’s Encrypt (Certbot)** for automated TLS certificates.
- **Robot Account** for non-interactive Docker push/pull (CI/CD safe).
- **Kubernetes** pulling images from Harbor using a **docker-registry secret**.

## Components

- **Harbor NGINX**: front door, terminates TLS.
- **Harbor Core/Registry/DB/Redis/Jobservice**: core services.
- **Certbot**: obtains certs in standalone mode (binds :80/:443 during issuance/renewal) or via webroot (alternative; not included here).
- **K8s Deployment + Service**: sample NGINX app using `imagePullSecrets`.

## Data Flow

1. Certbot validates domain ownership (HTTP-01) and stores certs in `/etc/letsencrypt/live/$DOMAIN/`.
2. Harbor is configured to use these certs for HTTPS.
3. Docker clients log in to Harbor using **Robot credentials** and push images to `https://$DOMAIN/<project>/<repo>:<tag>`.
4. Kubernetes pulls images from Harbor using the `harbor-secret` of type `kubernetes.io/dockerconfigjson`.
