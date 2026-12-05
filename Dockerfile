FROM rust:1.100.1-trixie@sha256:81a87d0b3d296888fc77f27fa8cd09a17b211a77f029254cbd6e67d148ec4539 AS builder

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
