FROM registry.access.redhat.com/ubi9-minimal:9.4

RUN microdnf -y update && microdnf -y install tar gzip tzdata ca-certificates shadow-utils \
    && microdnf clean all

ARG JRE_URL="https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.11+9/OpenJDK17U-jre_x64_linux_hotspot_17.0.11_9.tar.gz"
RUN curl -fsSL "$JRE_URL" -o /tmp/jre.tgz \
  && mkdir -p /opt/java && tar -xzf /tmp/jre.tgz -C /opt/java --strip-components=1 \
  && rm -f /tmp/jre.tgz

ARG TINI_VERSION="v0.19.0"
RUN curl -fsSL -o /usr/local/bin/tini "https://github.com/krallin/tini/releases/download/${TINI_VERSION}/tini-amd64" \
  && chmod +x /usr/local/bin/tini


RUN groupadd -g 1001 kafka && useradd -u 1001 -g kafka kafka
ENV JAVA_HOME=/opt/java PATH="/opt/java/bin:${PATH}"
USER kafka
WORKDIR /home/app

ENTRYPOINT ["/usr/local/bin/tini","--"]