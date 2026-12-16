FROM public.ecr.aws/docker/library/rust
RUN apt-get update 
RUN apt-get install -y protobuf-compiler
RUN apt-get install -y libssl-dev
RUN apt-get install -y nasm
RUN cargo install dioxus-cli --locked
RUN apt-get install -y libc6
RUN apt-get install -y libwayland-dev wayland-protocols pkg-config
RUN rustup target add wasm32-unknown-unknown
