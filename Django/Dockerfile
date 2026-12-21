FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PYTHONPATH=/app/app
ENV DJANGO_SETTINGS_MODULE=app.settings

CMD ["gunicorn", "--chdir", "/app/app", "app.wsgi:application", "--bind", "0.0.0.0:8000"]
