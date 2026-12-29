FROM rust:1.101.0-trixie@sha256:5acc77a1b13f4770295cabb9bec92ad15fea1f773af2e468a26af954b2fb31be AS builder

WORKDIR /build

RUN git clone --depth 1 https://github.com/TeamFlos/phira-mp.git .

COPY ./fixed_port.patch /build/

RUN git apply fixed_port.patch && \
    cargo build --release --locked -p phira-mp-server && \
    mkdir -p /out/log && \
    cp target/release/phira-mp-server /out/

FROM gcr.io/distroless/cc-debian13:nonroot@sha256:147226966a55b5d45e282d5c504872f2b0abcc2ef2a3a7eba44f8e175f872bdd

WORKDIR /app
COPY --from=builder --chown=65532:65532 /out/ /app/

ENV RUST_LOG=info
ENV PORT=12346

EXPOSE 12346

ENTRYPOINT [ "/app/phira-mp-server" ]
