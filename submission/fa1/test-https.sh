#!/usr/bin/env bash
# Tester le certificat et les routes sans écrire dans la base de rétroactions.
set -euo pipefail
tmp=$(mktemp -d)
pid=""
cleanup() {
  if [[ -n "$pid" ]]; then
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  fi
  rm -rf -- "$tmp"
}
trap cleanup EXIT
kubectl -n default rollout status deployment/sentence-https --timeout=180s
kubectl -n default port-forward --address 127.0.0.1 svc/sentence-https :443 >"$tmp/tunnel" 2>&1 &
pid=$!
port=""
for i in {1..60}; do
  port=$(sed -n 's/^Forwarding from 127\.0\.0\.1:\([0-9]*\) .*/\1/p' "$tmp/tunnel")
  [[ -n "$port" ]] && break
  sleep 0.5
done
if [[ -z "$port" ]]; then cat "$tmp/tunnel" >&2; exit 1; fi
# Lire uniquement le certificat public de la CA, sans modifier le magasin de confiance.
kubectl -n default exec deployment/sentence-https -- cat /data/caddy/pki/authorities/local/root.crt > "$tmp/ca.crt"
url="https://localhost:$port"
request() {
  local path=$1 code
  shift
  code=$(curl --noproxy '*' --resolve "localhost:$port:127.0.0.1" --cacert "$tmp/ca.crt" \
    --max-time 20 --silent --show-error --retry 3 --retry-delay 2 --retry-all-errors \
    -o "$tmp/body" -w '%{http_code}' "$@" "$url$path")
  printf '%s  HTTP %s\n' "$path" "$code"
  [[ "$code" == 200 ]] || exit 1
}
request /
grep -iq '<html' "$tmp/body" || { echo "Page HTML attendue"; exit 1; }
request /api/polarity -H 'Content-Type: application/json' --data '{"sentence":"I love it"}'
grep -Eq '"polarity"[[:space:]]*:[[:space:]]*[-0-9]' "$tmp/body" || { echo "Polarité absente"; exit 1; }
request /admin/feedback
grep -Eq '^[[:space:]]*\[' "$tmp/body" || { echo "Liste de rétroactions attendue"; exit 1; }
echo "OK : certificat de localhost vérifié, interface, analyse et lecture des rétroactions accessibles en HTTPS."
echo "POST /api/feedback non exécuté pour éviter une écriture SQLite."
