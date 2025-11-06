FROM python:3.13-alpine

RUN apk add --no-cache \
    git \
    skopeo \
    openssh-client

RUN --mount=type=ssh \
    mkdir -p ~/.ssh && \
    ssh-keyscan github.com >> ~/.ssh/known_hosts

RUN pip install uv
WORKDIR /app

COPY . .
RUN uv sync --frozen 

ENTRYPOINT ["python", "src/main.py"]
