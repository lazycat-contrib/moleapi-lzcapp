FROM debian:trixie-slim AS unpack
ADD --checksum=sha256:ed157a6d6a287c0178438f5e92ce3117f6e771769c38147eb4f28b99971d99ad https://github.com/ca-x/moleapi-web/releases/download/v0.3.3/moleapi-server-x86_64-unknown-linux-gnu.tar.gz /server.tar.gz
RUN mkdir /opt/moleapi && tar xzf /server.tar.gz -C /opt/moleapi

FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libstdc++6 zlib1g && rm -rf /var/lib/apt/lists/*
COPY --from=unpack /opt/moleapi /opt/moleapi
WORKDIR /data
ENV MOLEAPI_LICENSE_DIR=/data/licenses
RUN /opt/moleapi/moleapi-server --version | grep -F '0.3.3' && /opt/moleapi/runtime/java/payload/bin/java -version && test -s /opt/moleapi/runtime/dubbo/engine.jar
COPY --chmod=755 entrypoint.sh /usr/local/bin/start-moleapi
RUN --mount=type=bind,source=smoke.sh,target=/tmp/smoke.sh \
    --mount=type=tmpfs,target=/data --mount=type=tmpfs,target=/tmp/test-licenses \
    bash /tmp/smoke.sh
ENTRYPOINT ["/usr/local/bin/start-moleapi"]
