FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
 && useradd -u 10001 -m appuser \
 && mkdir /data && chown appuser:appuser /data
COPY api.py .
USER appuser
CMD ["gunicorn","--bind","0.0.0.0:8000","--workers","2","api:app"]
