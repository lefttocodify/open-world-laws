# The build image: the pinned Lean toolchain and nothing else.
#
# CI builds it on every pull request and publishes it from main as
# ghcr.io/lefttocodify/open-world-laws-build. Run the build in it with no network:
#
#   docker run --rm --network none -v "$PWD:/work" <image> lake build --wfail
#
# The toolchain is for linux/amd64, the platform CI runs on.

# Stage 1: download the toolchain, check its SHA-256 and unpack it. Python 3.14's
# tarfile reads zstd, so this stage needs nothing else.
FROM python:3.14-slim-trixie@sha256:38252129834048ebaf378a26f982717f92dc6328708291e8638eb3d9c5940e58 AS fetch

ARG LEAN_VERSION=4.36.0
ARG LEAN_SHA256=2b7ab1ed8b92d2e6abfaf41344823b510064dbc9c0260cac73eb496ab2dea6eb

# The image must hold the toolchain that lean-toolchain names, so a change to one
# without the other fails here.
COPY lean-toolchain /tmp/lean-toolchain
RUN test "$(cat /tmp/lean-toolchain)" = "leanprover/lean4:v${LEAN_VERSION}"

ADD --checksum=sha256:${LEAN_SHA256} \
    https://github.com/leanprover/lean4/releases/download/v${LEAN_VERSION}/lean-${LEAN_VERSION}-linux.tar.zst \
    /tmp/lean.tar.zst
RUN python3 -m tarfile --extract /tmp/lean.tar.zst /opt \
    && mv "/opt/lean-${LEAN_VERSION}-linux" /opt/lean

# Stage 2: the toolchain alone, on a slim base.
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

LABEL org.opencontainers.image.source="https://github.com/lefttocodify/open-world-laws" \
      org.opencontainers.image.description="The pinned Lean toolchain that builds Open World Laws" \
      org.opencontainers.image.licenses="Apache-2.0"

COPY --from=fetch /opt/lean /opt/lean
ENV PATH=/opt/lean/bin:$PATH
WORKDIR /work
CMD ["lake", "build", "--wfail"]
