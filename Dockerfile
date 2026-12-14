FROM python:3.13-slim

ARG UID=1000
ARG GID=1000

ENV PYTHONUNBUFFERED=1 \
    HOME=/opt/app \
    UV_CACHE_DIR=/opt/app/.cache/uv \
    UV_PROJECT_ENVIRONMENT=/opt/app/.venv \
    PATH="/opt/app/.venv/bin:/home/django/.local/bin:$PATH"

RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    libpq-dev \
    gcc \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

RUN groupadd -g "${GID}" django && useradd --create-home --no-log-init -u "${UID}" -g "${GID}" django

RUN mkdir -p /opt/app /opt/app/.cache/uv /opt/app/.venv && chown -R "${UID}:${GID}" /opt/app

USER django
WORKDIR /opt/app

COPY --chown="${UID}:${GID}" README.md pyproject.toml uv.lock* /opt/app/
RUN --mount=type=cache,target=/opt/app/.cache/uv,uid=${UID},gid=${GID} \
    uv sync --locked --no-install-project