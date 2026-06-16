# Используем легковесный, но стабильный образ
FROM python:3.11-slim

# Устанавливаем системные зависимости для OpenCV и работы с графикой
RUN apt-get update && apt-get install -y \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Копируем и устанавливаем зависимости Python
# Ставим сразу через pip, так как внутри контейнера виртуальное окружение не обязательно
RUN pip install --no-cache-dir \
    aiogram==3.13.1 \
    ultralytics \
    pydantic-settings

# Копируем остальной код
COPY . .

CMD ["python", "main.py"]