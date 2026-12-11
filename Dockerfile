# Image that only carries one Hermes Desktop installer file.
FROM scratch
ARG FILE
COPY ${FILE} /
LABEL org.opencontainers.image.source="https://github.com/aston668334/hermes" \
      org.opencontainers.image.description="Hermes Desktop (NousResearch/hermes-agent) installer mirror" \
      org.opencontainers.image.licenses="MIT"
