
# Troubleshooting

## Certbot fails to obtain a certificate
- Ensure DNS **A record** resolves `DOMAIN` to your server public IP.
- Open **ports 80/443** on firewall/security group.
- Stop services that bind to 80/443 during issuance (nginx/apache/Harbor's nginx).

## Harbor HTTPS not working
- Double-check `harbor.yml` `https.certificate` and `https.private_key` paths.
- Restart Harbor: `docker compose down && docker compose up -d` from `$HARBOR_DIR`.

## Cannot push/pull
- Use the **exact robot username** (copy button in Harbor UI) and token.
- Confirm project name in the image path: `DOMAIN/<project>/<repo>:<tag>`.
- Assign **push/pull** permissions to the robot within that project.

## Kubernetes image pull errors
- Secret must exist in the **same namespace** as the workload.
- Reference the secret under `spec.template.spec.imagePullSecrets`.
- Inspect: `kubectl describe pod <name> -n $NAMESPACE` and check events.

## NodePort not reachable
- Use the node's IP and ensure the chosen `NODEPORT` is open/allowed.

## Renewals break TLS
- Use `scripts/harbor_cert_renew.sh` which stops Harbor's nginx before renewal
  and starts it again afterward.
