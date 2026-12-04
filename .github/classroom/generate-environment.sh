#!/usr/bin/env bash
set -euo pipefail
mkdir -p v3/postman

cat > v3/postman/environment.json <<'EOF'
{
  "name": "[rsoi][lab5] Car Renntal Service",
  "values": [
    { "key": "serviceUrl", "value": "http://lab5.local:8081", "enabled": true },
    { "key": "identityProviderUrl", "value": "http://localhost:8082", "enabled": true },
    { "key": "username", "value": "lab5-user", "enabled": true },
    { "key": "password", "value": "lab5-user", "enabled": true },
    { "key": "clientId", "value": "lab5-client", "enabled": true },
    { "key": "clientSecret", "value": "lab5-secret-dev", "enabled": true }
  ],
  "_postman_variable_scope": "environment"
}
EOF