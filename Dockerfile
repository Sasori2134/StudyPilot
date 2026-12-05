FROM python:3.15.2-slim

RUN apt-get update && apt-get upgrade -y && \
rm -rf /var/lib/apt/lists/*

WORKDIR /app
    
COPY pyproject.toml poetry.lock README.md ./

RUN pip install --no-cache-dir poetry && poetry --no-root install

COPY . .

CMD [ "poetry", "run", "uvicorn", "src.studypilot.app.main:app", "--host", "0.0.0.0", "--reload"]