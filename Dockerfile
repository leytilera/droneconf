FROM rust:trixie as builder

RUN apt update && apt install -y libssl-dev

WORKDIR /usr/src/droneconf

COPY Cargo.toml ./
COPY src/ src/

RUN cargo build --release

FROM debian:trixie

COPY --from=builder /usr/src/droneconf/target/release/droneconf /usr/bin

RUN apt update && apt install -y libssl3 dumb-init ca-certificates && update-ca-certificates

VOLUME ["/data"]

ENTRYPOINT ["/usr/bin/dumb-init", "--", "/usr/bin/droneconf", "--config", "/data/config.toml"]
