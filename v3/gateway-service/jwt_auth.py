import os
import jwt
from jwt import PyJWKClient
from fastapi import HTTPException
from typing import Any


KEYCLOAK_ISSUER = os.getenv(
    "KEYCLOAK_ISSUER",
    "http://localhost:8082/realms/rsoi-lab5",
)
KEYCLOAK_JWKS_URL = os.getenv(
    "KEYCLOAK_JWKS_URL",
    "http://host.docker.internal:8082/realms/rsoi-lab5/protocol/openid-connect/certs",
)

_jwks_client = PyJWKClient(KEYCLOAK_JWKS_URL, cache_keys=True, lifespan=3600)


def validate_token(token: str) -> dict[str, Any]:
    try:
        signing_key = _jwks_client.get_signing_key_from_jwt(token)
        payload = jwt.decode(
            token,
            signing_key.key,
            algorithms=["RS256"],
            issuer=KEYCLOAK_ISSUER,
            options={"verify_aud": False},
        )
        return payload
    except jwt.ExpiredSignatureError as exc:
        raise HTTPException(status_code=401, detail="Token expired") from exc
    except (jwt.InvalidTokenError, jwt.PyJWKClientError) as exc:
        raise HTTPException(status_code=401, detail="Invalid token") from exc
