# Workaround because the ARG doesn't expand properly in COPY
# https://stackoverflow.com/a/63472135
ARG PSINODE_IMAGE
FROM ${PSINODE_IMAGE} AS psinode

FROM ubuntu:22.04
COPY --from=psinode /opt/psidk-ubuntu-2204/bin/psibase /opt/psidk-ubuntu-2204/bin/psibase
COPY --from=psinode /opt/psidk-ubuntu-2204/share /opt/psidk-ubuntu-2204/share

ENV PSIDK_HOME=/opt/psidk-ubuntu-2204
ENV PATH=$PSIDK_HOME/bin:$PATH

LABEL org.opencontainers.image.title="psibase"
LABEL org.opencontainers.image.description="This docker image provides access to the Psibase CLI tool for local or remote administration of a Psinode instance."
LABEL org.opencontainers.image.vendor="Avelsi"
LABEL org.opencontainers.image.url="https://github.com/avelsi-io/image-builders/pkgs/container/psibase"
LABEL org.opencontainers.image.documentation="https://github.com/avelsi-io/image-builders"
LABEL org.opencontainers.image.source="https://github.com/avelsi-io/image-builders"

ENTRYPOINT ["psibase"]
