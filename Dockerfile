# Dragonfly with S3-enabled backups, ready for GHCR and Coolify
# PRODUCTION: Pin to specific version instead of :latest
# Example: FROM docker.dragonflydb.io/dragonflydb/dragonfly:v1.15.1
FROM docker.dragonflydb.io/dragonflydb/dragonfly:v1.34.2

# Copy our entrypoint wrapper that builds flags from env vars
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

# Defaults (can be overridden at runtime)
ENV DF_DIR=/data \
    LOGTOSTDERR=true \
    DBFILENAME="dump-{timestamp}" \
    S3_USE_HTTPS=true \
    S3_SIGN_PAYLOAD=true \
    S3_EC2_METADATA=false

# Expose Redis-compatible port
EXPOSE 6379

# Local data dir (used if not writing to S3)
VOLUME ["/data"]

# Health check - verify Dragonfly responds to PING
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD redis-cli ping || exit 1

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD []
