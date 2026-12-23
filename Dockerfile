FROM python:3.9.10-slim

WORKDIR /app

RUN python -m pip install --no-cache-dir --upgrade pip==26.0.1

COPY requirements.txt .
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5000

CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:${PORT:-10000} sever:app"]
