MAKEFLAGS+="-j 2"

.PHONY: build
build:
	docker compose build --progress=plain --no-cache

.PHONY: dev
dev:
	docker compose up -d

.PHONY: stop
stop:
	docker compose down

.PHONY: bash
bash:
	docker compose run tuto_django bash

.PHONY: lock
lock:
	docker compose run tuto_django poetry lock

.PHONY: check
check:
	docker compose run tuto_django make -C /opt/app/projet check

.PHONY: update
update:
	docker compose run tuto_django make -C /opt/app/projet update

.PHONY: python
python:
	docker compose exec tuto_django poetry run bpython