FROM python:3.12

WORKDIR /app

# Install tools
RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN wget -O /usr/local/bin/p4 \
    https://cdist2.perforce.com/perforce/r24.2/bin.linux26x86_64/p4 \
    && chmod +x /usr/local/bin/p4

RUN python -m venv venv

ENV PATH="/app/venv/bin:$PATH"

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 6080

ENTRYPOINT ["python", "start_debug.py"]
