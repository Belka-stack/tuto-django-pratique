MAKEFLAGS+="-j 2"

.PHONY: build
build:
	docker compose build --progress=plain --no-cache

.PHONY: dev
dev:
	docker compose up -d --remove-orphans

.PHONY: stop
stop:
	docker compose down --remove-orphans

.PHONY: bash
bash:
	docker compose run --rm tuto_django bash

.PHONY: lock
lock:
	docker compose run --rm tuto_django uv lock

.PHONY: check
check:
	docker compose run --rm tuto_django make -C /opt/app/projet check

.PHONY: update
update:
	docker compose run --rm tuto_django make -C /opt/app/projet update

.PHONY: python
python:
	docker compose exec -w /opt/app/projet tuto_django uv run --no-sync bpython

.PHONY: django_ip
django_ip:
	docker inspect -f '{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' tuto_django > projet/internal_django_ip_address.txt

.PHONY: shell
shell:
	docker compose exec -w /opt/app/projet tuto_django uv run --no-sync python manage.py shell_plus

.PHONY: logs
logs:
	docker compose logs tuto_django -f

.PHONY: create_admin
create_admin:
	docker compose run --rm tuto_django make -C /opt/app/projet create_admin