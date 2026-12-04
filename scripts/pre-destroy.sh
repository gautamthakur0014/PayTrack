set -uo pipefail

ENV_NAME="${1:?usage: $0 <dev|prod>}"
REGION="${AWS_REGION:-ap-south-1}"
CLUSTER="paytrack-${ENV_NAME}"

aws eks update-kubeconfig --name "$CLUSTER" --region "$REGION" >/dev/null 2>&1 \
  || { echo "Cluster $CLUSTER not found - skipping."; exit 0; }

kubectl -n paytrack delete ingress --all --ignore-not-found --wait=true --timeout=300s || true

for i in $(seq 1 40); do
  LEFT=$(aws resourcegroupstaggingapi get-resources --region "$REGION" \
    --resource-type-filters elasticloadbalancing:loadbalancer \
    --tag-filters "Key=elbv2.k8s.aws/cluster,Values=${CLUSTER}" \
    --query 'length(ResourceTagMappingList)' --output text)
  [ "$LEFT" = "0" ] && { echo "ALB removed."; exit 0; }
  echo "Waiting for ALB deletion ($i/40)..."; sleep 15
done
echo "WARNING: ALB still present - check EC2 > Load Balancers before destroying."
exit 1
