# Practical Prompt Engineering Workshop

Teaching material: 14 notebooks on writing prompts for apps. A learner must be able to clone it and run it.

## Commands
- `make setup`: create `.env` from `env.example` and install with uv.
- `make run`: start JupyterLab on port 8888.
- `make check`: offline gate. It must print `check: 0 problems`.
- `make verify`: the paid proof. It runs every notebook on a real model. It needs a key.
- `make up` and `make down`: the same JupyterLab in Docker.

## Layout
- `01-...ipynb` to `14-...ipynb`: the lessons, in order.
- `llm.py`: the only file that calls a model or names one. Copied from `curriculum/workshop-kit`. Do not edit it here.
- `scripts/check.py`, `scripts/verify.py`, `.github/workflows/check.yml`: copied from the kit. Do not edit them here.
- `docs/images/`: the README picture.

## Rules
- Every model call goes through `llm.chat`. Use `schema=` for shape. Never send `temperature` or an assistant prefill.
- Keep notebook outputs empty unless `make verify` wrote them.
- Plain English at grade 6, short sentences, no em dashes. Explanations go in notebook prose, not code comments.
- Add a package to `pyproject.toml` and run `uv lock`. Never use `%pip` in a notebook.
- `env.example` lists every setting the code reads, with empty keys.
