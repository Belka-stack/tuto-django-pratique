MAKEFLAGS+="-j 2"

.PHONY: dev
dev:
	uv run --no-sync python manage.py runserver 0.0.0.0:8000

.PHONY: check
check:
	uv run --no-sync python manage.py check

.PHONY: update
update:
	uv run --no-sync python manage.py makemigrations
	uv run --no-sync python manage.py migrate
	uv run --no-sync python manage.py collectstatic --no-input

.PHONY: create_admin
create_admin:
	DJANGO_SUPERUSER_PASSWORD=adminadmin uv run --no-sync python manage.py createsuperuser --noinput --username admin --email admin@example.com