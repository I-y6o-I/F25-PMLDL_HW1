FROM python:3.11-slim

WORKDIR /app

COPY ../frontend ./frontend

RUN pip install --no-cache-dir streamlit requests matplotlib seaborn

EXPOSE 8501

CMD ["streamlit", "run", "frontend/frontend.py", "--server.port=8501", "--server.address=0.0.0.0"]