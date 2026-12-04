set -euo pipefail

ENV_NAME="${1:?usage: $0 <dev|prod> <env-file>}"
ENV_FILE="${2:?usage: $0 <dev|prod> <env-file>}"
REGION="${AWS_REGION:-ap-south-1}"
SECRET_ID="paytrack/${ENV_NAME}/server"

JSON=$(jq -Rn '
  ["NODE_ENV","PORT","CLIENT_URL","JWT_ACCESS_EXPIRY","JWT_REFRESH_EXPIRY"] as $deny
  | [ inputs
      | rtrimstr("\r")
      | select(length > 0 and (startswith("#") | not) and contains("="))
      | capture("^(?<k>[^=]+)=(?<v>.*)$")
      | .k |= gsub("\\s"; "")
      | .k as $k
      | select(($deny | index($k)) == null)
      | {key: .k, value: (.v | sub("^\""; "") | sub("\"$"; ""))}
    ] | from_entries' "$ENV_FILE")

echo "$JSON" | jq -e 'has("MONGO_URI") and has("REDIS_URL") and has("JWT_ACCESS_SECRET") and has("JWT_REFRESH_SECRET")' >/dev/null \
  || { echo "ERROR: MONGO_URI / REDIS_URL / JWT_* missing in $ENV_FILE"; exit 1; }

aws secretsmanager put-secret-value --region "$REGION" \
  --secret-id "$SECRET_ID" --secret-string "$JSON" >/dev/null
echo "Uploaded to $SECRET_ID with keys:"
echo "$JSON" | jq -r 'keys[]' | sed 's/^/  - /'
