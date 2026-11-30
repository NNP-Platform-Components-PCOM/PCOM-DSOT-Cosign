# PCOM - DSOT - Cosign

**DevSecOps Tool: Cosign** - Sigstore cosign CLI on Alpine, for signing and verifying container images (`COSIGN_YES=true`). Part of the Nubo Native Platform (NNP)
DevSecOps tooling images.

## Image

Published to Docker Hub on every push to `main`:

```
docker.io/nubonativesolution/pcom-dsot-cosign:v3.0.5
docker.io/nubonativesolution/pcom-dsot-cosign:latest
```

Architecture: `linux/amd64`.

## Build locally

```bash
docker build -t pcom-dsot-cosign:v3.0.5 .
```

## CI/CD

`.github/workflows/build.yml` is a thin caller for the shared
[`PCOM-CICD`](https://github.com/NNP-Platform-Components-PCOM/PCOM-CICD)
reusable pipeline: build with Buildx, publish with SBOM + provenance, sign with
**cosign keyless** (OIDC), and scan with Trivy and Grype (results in the
**Security** tab). Pull requests build and scan without publishing. The image
is rebuilt weekly to pick up upstream security updates.

## License

Apache-2.0 for the packaging in this repository. Cosign is distributed by its
upstream project under its own license terms.
