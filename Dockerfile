# Python base image
FROM python:3.10-slim

# Çalışma dizini
WORKDIR /app

# requirements kopyala
COPY requirements.txt .

# bağımlılıkları yükle
RUN pip install --no-cache-dir -r requirements.txt

# projeyi kopyala
COPY . .

# port
EXPOSE 8000

# uygulamayı başlat
CMD ["uvicorn", "api:app", "--host", "0.0.0.0", "--port", "8000"]