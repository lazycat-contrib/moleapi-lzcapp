FROM debian:trixie-slim AS unpack
ADD --checksum=sha256:176a0f2b2427801c1825e2a859796a79d36e3b5f4cd151290db85e0d4c6d4cfc https://github.com/ca-x/moleapi-web/releases/download/v0.3.2/moleapi-server-x86_64-unknown-linux-gnu.tar.gz /server.tar.gz
RUN mkdir /opt/moleapi && tar xzf /server.tar.gz -C /opt/moleapi

FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libstdc++6 zlib1g && rm -rf /var/lib/apt/lists/*
COPY --from=unpack /opt/moleapi /opt/moleapi
WORKDIR /data
ENV MOLEAPI_LICENSE_DIR=/data/licenses
RUN /opt/moleapi/moleapi-server --version | grep -F '0.3.2' && /opt/moleapi/runtime/java/payload/bin/java -version && test -s /opt/moleapi/runtime/dubbo/engine.jar
ENTRYPOINT ["/opt/moleapi/moleapi-server", "--database", "/data/moleapi.db"]
