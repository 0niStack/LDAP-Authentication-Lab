#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[ -f .env ] || cp .env.example .env
set -a; . ./.env; set +a
B=dc=internal,dc=example,dc=com

docker compose up -d --wait
for u in jing demo; do
  docker compose exec -T ldap ldappasswd -x -H ldap://localhost \
    -D "cn=admin,$B" -w "$LDAP_ADMIN_PASSWORD" \
    -s "$USER_PASSWORD" "uid=$u,ou=people,$B"
done
echo "ready: ldap://127.0.0.1:1389"
