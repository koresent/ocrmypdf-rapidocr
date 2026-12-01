ARG OCRMYPDF_IMAGE=docker.io/jbarlow83/ocrmypdf:latest
FROM ${OCRMYPDF_IMAGE}

ARG RAPIDOCR_LANGUAGES="rus"

USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

USER app
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy

WORKDIR /app
RUN uv sync --frozen --no-cache \
    --extra webservice --extra watcher --extra rapidocr --no-dev \
    --no-install-package pyarrow

RUN python -m ocrmypdf.builtin_plugins.rapidocr_ocr download ${RAPIDOCR_LANGUAGES}

WORKDIR /data
