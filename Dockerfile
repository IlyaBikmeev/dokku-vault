FROM hashicorp/vault:1.29

EXPOSE 8200

# Dev mode — you can either add token to env or generate it when container starts
ENV VAULT_DEV_ROOT_TOKEN_ID=""
ENV VAULT_DEV_LISTEN_ADDRESS="0.0.0.0:8200"

CMD ["server", "-dev"]