poetry add bpython psycopg2-binary
poetry add bpython psycopg2-binary
poetry add bpython psycopg2-binary
quit
Quit
Quit()
exit
poetry add bpython psycopg2-binary
make python
make python
make python3
exit
poetry add django-debug-toolbar
exit
poetry add django-extensions bpython
poetry run python ./manage.py --help
cd /opt/app/projet && poetry run python ./manage.py --help
poetry run python manage.py migrate
clear
git checkout -b dev-tools
git add .
git commit -m "feat(dev): ajout django-debug-toolbar, django-extensions et commandes make (shell, logs, create_admin, django_ip)"
git push -u origin dev-tools
git checkout main && git merge dev-tools && git push origin main
exit
