# Vault (Dev Mode)

HashiCorp Vault in dev mode for local/staging use.

## Deploy to Dokku

```bash
# Create app
dokku apps:create test-vault

# Map port 80 → 8200
dokku ports:set test-vault http:80:8200

# Set token (required)
dokku config:set test-vault VAULT_DEV_ROOT_TOKEN_ID="$(openssl rand -base64 32)"

# Deploy
git push dokku main
```

## Token

Generate and set before first deploy:

```bash
TOKEN=$(openssl rand -base64 32)
dokku config:set test-vault VAULT_DEV_ROOT_TOKEN_ID="$TOKEN"
# Use same token in backend: VAULT_TOKEN=$TOKEN
```

## Usage

- URL: https://your-vault-domain
- Token: from VAULT_DEV_ROOT_TOKEN_ID

## Warning

Dev mode: no persistence, single root token. Use only for dev/staging.
