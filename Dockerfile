# syntax=docker/dockerfile:1.7
#
# PCOM - DSOT - Cosign
# --------------------
# Sigstore cosign CLI on Alpine.
#
# Build:
#   docker build -t pcom-dsot-cosign:v3.0.5 .

ARG base_image=docker.io/library/alpine
ARG base_version=3

FROM ${base_image}:${base_version}

# --- OCI image metadata (populated by CI, overridable at build time) ---------
ARG BUILD_DATE
ARG VCS_REF
ARG VERSION="v3.0.5"

LABEL org.opencontainers.image.title="pcom-dsot-cosign" \
      org.opencontainers.image.description="Sigstore cosign CLI for signing and verifying container images." \
      org.opencontainers.image.vendor="Nubo Native Platform" \
      org.opencontainers.image.source="https://github.com/NNP-Platform-Components-PCOM/PCOM-DSOT-Cosign" \
      org.opencontainers.image.url="https://github.com/NNP-Platform-Components-PCOM/PCOM-DSOT-Cosign" \
      org.opencontainers.image.base.name="${base_image}:${base_version}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.created="${BUILD_DATE}"

ENV COSIGN_YES="true"
ARG COSIGN_VERSION=v3.0.5

RUN apk add --no-cache curl \
    && curl -fsSL -o /usr/local/bin/cosign \
       "https://github.com/sigstore/cosign/releases/download/${COSIGN_VERSION}/cosign-linux-amd64" \
    && chmod +x /usr/local/bin/cosign \
    && cosign version
