FROM ghcr.io/astral-sh/uv:debian-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    highlight \
    gnuplot-nox \
    make \
    ca-certificates \
    jq \
    python3 \
    dos2unix \
    && rm -rf /var/lib/apt/lists/*

COPY --from=mwader/static-ffmpeg:latest /ffmpeg /usr/local/bin/ffmpeg
COPY --from=oven/bun:debian /usr/local/bin/bun /usr/local/bin/bun
# bunx is just bun invoked under another name; the oven/bun image ships it as a symlink
RUN ln -s /usr/local/bin/bun /usr/local/bin/bunx

WORKDIR /app
