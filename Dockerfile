FROM python:3.10-slim-bullseye

# Install build tools, MySQL dev libraries, pkg-config
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       build-essential default-libmysqlclient-dev pkg-config \
    && pip install --no-cache-dir --upgrade pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt /app/
RUN pip install --no-cache-dir --requirement /app/requirements.txt

COPY . /app

EXPOSE 5000

CMD ["python", "server.py"]

