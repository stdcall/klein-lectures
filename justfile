set dotenv-load

python := "uv run --locked python"

default: build

build:
    {{python}} scripts/build.py

corrections:
    {{python}} scripts/build.py --corrections

fmt:
    typstyle --wrap-text=fill -l 80 -i content

lint:
    typstyle --wrap-text=fill -l 80 --check content
    {{python}} scripts/validate.py --source

test: build corrections
    {{python}} scripts/validate.py --pdf

check-lsp:
    {{python}} scripts/check_lsp.py

check: lint test check-lsp

check-sage:
    {{python}} checks/sage_check.py

check-lean:
    {{python}} checks/lean/check_axioms.py
