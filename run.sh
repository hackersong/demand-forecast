#!/bin/sh
# Convenience launcher: always run the dev server with the project virtualenv,
# so a stale system Python (which lacks the project dependencies) can never
# produce "WSGI application 'config.wsgi.application' could not be loaded".
cd "$(dirname "$0")" || exit 1
if [ ! -x .venv/bin/python ]; then
    echo "错误：未找到 .venv/bin/python，请先创建虚拟环境：" >&2
    echo "  python3 -m venv .venv && .venv/bin/pip install -r requirements.txt" >&2
    exit 1
fi
exec .venv/bin/python manage.py runserver "$@"
