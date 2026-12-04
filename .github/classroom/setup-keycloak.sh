#!/usr/bin/env bash
set -euo pipefail

KC="kubectl exec -n test deploy/keycloak -- /opt/keycloak/bin/kcadm.sh"

# настройка Keycloak
$KC config credentials --config /tmp/kcadm.config \
  --server http://localhost:8080 --realm master \
  --user admin --password admin

# создание realm
$KC create realms --config /tmp/kcadm.config -s realm=rsoi-lab5 -s enabled=true

# создание клиента
$KC create clients -r rsoi-lab5 --config /tmp/kcadm.config \
  -s clientId=lab5-client -s enabled=true -s protocol=openid-connect \
  -s publicClient=false -s secret=lab5-secret-dev \
  -s standardFlowEnabled=true -s directAccessGrantsEnabled=true \
  -s serviceAccountsEnabled=true \
  -s 'redirectUris=["http://localhost:8080/*"]'

# создание пользователя
$KC create users -r rsoi-lab5 --config /tmp/kcadm.config \
  -s username=lab5-user -s enabled=true -s emailVerified=true \
  -s firstName=Lab -s lastName=User -s email=lab5-user@example.com

# установка пароля для пользователя
$KC set-password -r rsoi-lab5 --config /tmp/kcadm.config --username lab5-user --new-password lab5-user
