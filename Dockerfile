FROM python:3.13-slim

ARG UID=1000
ARG GID=1000

ENV PYTHONUNBUFFERED=1 \
    HOME=/opt/app \
    POETRY_CACHE_DIR=/opt/app/.cache \
    POETRY_VIRTUALENVS_PATH=/opt/app/.venv \
    PATH="/opt/app/.venv/bin:/home/django/.local/bin:$PATH"

RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    libpq-dev \
    gcc \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --upgrade pip poetry

RUN groupadd -g "${GID}" django && useradd --create-home --no-log-init -u "${UID}" -g "${GID}" django

RUN mkdir -p /opt/app /opt/app/.cache /opt/app/.venv && chown -R "${UID}:${GID}" /opt/app

USER django
WORKDIR /opt/app

COPY --chown="${UID}:${GID}" README.md pyproject.toml poetry.lock* /opt/app/
RUN poetry install --no-interaction --no-ansi --no-root