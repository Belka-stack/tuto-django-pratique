FROM python:3.13-slim

ARG UID=1000
ARG GID=1000

ENV PYTHONUNBUFFERED=1

RUN groupadd -g "${GID}" django && useradd --create-home --no-log-init -u "${UID}" -g "${GID}" django

RUN mkdir /opt/app && chown "${UID}:${GID}" /opt/app

USER django

WORKDIR /opt/app

COPY --chown="${UID}:${GID}" README.md pyproject.toml poetry.* /opt/app/