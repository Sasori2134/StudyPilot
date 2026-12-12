FROM python:3.15.2-slim

RUN apt-get update && apt-get upgrade -y && \
rm -rf /var/lib/apt/lists/*

WORKDIR /app
    
COPY pyproject.toml poetry.lock README.md ./

RUN pip install --no-cache-dir poetry && poetry config virtualenvs.in-project true &&\
poetry --no-root install

RUN groupadd -r app &&\
useradd -r -g app -m app

RUN chown app:app /app

COPY --chown=app:app . .

USER app

CMD [ "poetry", "run", "uvicorn", "src.studypilot.app.main:app", "--host", "0.0.0.0"]