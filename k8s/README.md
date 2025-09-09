
# Kubernetes Manifests

## Files
- `namespace.yaml` — Namespace for the demo app (default: `nginx-demo`).
- `nginx-deploy.yaml` — Deployment + NodePort Service using Harbor image and `imagePullSecrets`.

## Usage

```bash
kubectl apply -f namespace.yaml
# Create the Harbor pull secret
../scripts/create_k8s_secret.sh
# Deploy the app
kubectl apply -f nginx-deploy.yaml

kubectl get pods -n $NAMESPACE
kubectl get svc -n $NAMESPACE
```

Access the service via `http://<any-node-ip>:$NODEPORT`.
