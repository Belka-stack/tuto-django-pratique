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

.PHONY: django_ip
django_ip:
	docker inspect -f '{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' tuto_django > project/internal_django_ip_address.txt

.PHONY: shell
shell:
	docker compose run tuto_django poetry run python manage.py shell_plus

.PHONY: logs
logs:
	docker compose logs tuto_django -f


.PHONY: create_admin
create_admin:
	docker compose run tuto_django make create_admin