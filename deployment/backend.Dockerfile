FROM python:3.11-slim

WORKDIR /app

COPY ../backend ./backend
COPY ../model ./model

ENV PYTHONPATH=/app

RUN pip install --no-cache-dir fastapi uvicorn xgboost shap

EXPOSE 8000

CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]