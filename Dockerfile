FROM python:3.11-slim


WORKDIR /opt/sqlmap

RUN apt-get update && apt-get install -y --no-install-recommends git && \
    rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git .

# Set the working directory to a dedicated data folder
WORKDIR /data

# Points back to the sqlmap script in the other directory
ENTRYPOINT ["python3", "/opt/sqlmap/sqlmap.py"]


