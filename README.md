# ldap-minimal

```bash
cp .env.example .env
./up.sh
./test.sh jing
./test.sh demo
./test.sh jing wrongpass
docker compose down -v
```

| Item    | Value                                        |
|---------|----------------------------------------------|
| URL     | `ldap://127.0.0.1:1389`                      |
| Base DN | `dc=internal,dc=example,dc=com`            |
| Bind DN | `cn=readonly,dc=internal,dc=example,dc=com`|
| Users   | `ou=people`, filter `(uid=%s)`               |
| Groups  | `ou=groups`, filter `(member=%s)`            |

Lab only: plain LDAP on localhost. `seed.ldif` loads on first start only; run `docker compose down -v` after editing it.
