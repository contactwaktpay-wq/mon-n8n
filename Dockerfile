# n8n 1.123.102 (version corrigée : failles « Ni8mare » CVE-2026-21858 et suivantes)
# Données PERMANENTES dans une base Postgres externe gratuite (Supabase, projet n8n-waktpay, schéma « n8n »).
# Le mot de passe de la base est dans Render > Environment (DB_POSTGRESDB_PASSWORD), jamais ici.
FROM docker.io/n8nio/n8n:1.123.102

ENV NODE_OPTIONS="--max-old-space-size=380" \
    PORT=5678 \
    N8N_PORT=5678 \
    N8N_LISTEN_ADDRESS=0.0.0.0 \
    N8N_PROTOCOL=https \
    DB_TYPE=postgresdb \
    DB_POSTGRESDB_HOST=aws-0-us-west-2.pooler.supabase.com \
    DB_POSTGRESDB_PORT=5432 \
    DB_POSTGRESDB_DATABASE=postgres \
    DB_POSTGRESDB_USER=n8n_app.slgmxlvjokdgzugooymb \
    DB_POSTGRESDB_SCHEMA=n8n \
    DB_POSTGRESDB_POOL_SIZE=3 \
    DB_POSTGRESDB_CONNECTION_TIMEOUT=60000 \
    DB_POSTGRESDB_SSL_ENABLED=true \
    DB_POSTGRESDB_SSL_REJECT_UNAUTHORIZED=false \
    N8N_RUNNERS_ENABLED=false \
    N8N_DIAGNOSTICS_ENABLED=false \
    N8N_PERSONALIZATION_ENABLED=false \
    N8N_VERSION_NOTIFICATIONS_ENABLED=false \
    N8N_HIRING_BANNER_ENABLED=false \
    EXECUTIONS_DATA_PRUNE=true \
    EXECUTIONS_DATA_MAX_AGE=168 \
    EXECUTIONS_DATA_PRUNE_MAX_COUNT=1000 \
    N8N_PROXY_HOPS=1 \
    N8N_SECURE_COOKIE=true \
    WEBHOOK_URL=https://n8n-service-e8p0.onrender.com/ \
    N8N_EDITOR_BASE_URL=https://n8n-service-e8p0.onrender.com/ \
    GENERIC_TIMEZONE=Africa/Nouakchott \
    TZ=Africa/Nouakchott

EXPOSE 5678

# Anti-veille interne (toutes les 4 min). Plus AUCUNE création automatique de compte (l'ancien mot de passe public est retiré).
ENTRYPOINT ["/bin/sh", "-c", "(sleep 60; while true; do node -e 'fetch(\"https://n8n-service-e8p0.onrender.com/healthz\").catch(()=>{})'; sleep 240; done) & exec n8n start"]
