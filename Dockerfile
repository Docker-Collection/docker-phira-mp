FROM rust:1.100.1-trixie@sha256:81a87d0b3d296888fc77f27fa8cd09a17b211a77f029254cbd6e67d148ec4539 AS builder

WORKDIR /build

RUN git clone --depth 1 https://github.com/TeamFlos/phira-mp.git .

COPY ./fixed_port.patch /build/

RUN git apply fixed_port.patch && \
    cargo build --release --locked -p phira-mp-server && \
    mkdir -p /out/log && \
    cp target/release/phira-mp-server /out/

FROM gcr.io/distroless/cc-debian13:nonroot@sha256:46bae1955087b0be4992274c775bbc94896c664fad4a45c0ab0cbbb6d4cf47ea

WORKDIR /app
COPY --from=builder --chown=65532:65532 /out/ /app/

ENV RUST_LOG=info
ENV PORT=12346

EXPOSE 12346

ENTRYPOINT [ "/app/phira-mp-server" ]
