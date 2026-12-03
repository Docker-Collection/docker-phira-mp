FROM rust:1.100.1-trixie@sha256:6dcfb310c01d394058c01a3ab1ce8aea6a6c2b837ec4a8d0ce388251d7abcfc5 AS builder

WORKDIR /build

RUN git clone --depth 1 https://github.com/TeamFlos/phira-mp.git .

COPY ./fixed_port.patch /build/

RUN git apply fixed_port.patch && \
    cargo build --release --locked -p phira-mp-server && \
    mkdir -p /out/log && \
    cp target/release/phira-mp-server /out/

FROM gcr.io/distroless/cc-debian13:nonroot@sha256:29ee70762214fe8190cea04ef1c0a84a8365879e047ce8f911ae5a5ab2355fa2

WORKDIR /app
COPY --from=builder --chown=65532:65532 /out/ /app/

ENV RUST_LOG=info
ENV PORT=12346

EXPOSE 12346

ENTRYPOINT [ "/app/phira-mp-server" ]
