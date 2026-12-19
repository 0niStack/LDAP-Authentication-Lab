#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; . ./.env; set +a
B=dc=internal,dc=example,dc=com
USER_ID=${1:-jing}
PASS=${2:-$USER_PASSWORD}
[[ $USER_ID =~ ^[a-zA-Z0-9._-]+$ ]] || { echo "invalid username"; exit 1; }
[ -n "$PASS" ] || { echo "empty password"; exit 1; }
DN="uid=$USER_ID,ou=people,$B"

ldap() { docker compose exec -T ldap "$@"; }

ldap ldapwhoami -x -H ldap://localhost -D "$DN" -w "$PASS"
echo "groups:"
ldap ldapsearch -x -LLL -H ldap://localhost \
  -D "cn=readonly,$B" -w "$LDAP_READONLY_PASSWORD" \
  -b "ou=groups,$B" "(member=$DN)" cn
