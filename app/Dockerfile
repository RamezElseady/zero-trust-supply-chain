FROM python:3.12-slim

WORKDIR /app
## Prevents Python from creating .pyc files and __pycache__ folders to keep the image clean
ENV PYTHONDONTWRITEBYTECODE=1  \ 
#  Forces Python logs to print directly to the terminal without buffering (important for docker/k8s logs)  
    PYTHONUNBUFFERED=1

RUN groupadd --system appgroup && \
    useradd --system --gid appgroup --no-create-home appuser

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt && \
    find /usr /lib /opt /var /root -iname "*setuptools*" -not -path "*/pip/_internal/*" -prune 2>/dev/null | while IFS= read -r p; do echo "Removing: $p"; rm -rf "$p"; done

COPY --chown=appuser:appgroup main.py .

USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]