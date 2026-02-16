#!/bin/bash

# =========================================
# Bash-скрипт автоматизации аналитической задачи
# 1. Установка окружения
# 2. Загрузка данных
# 3. Запуск Python-аналитического скрипта
# =========================================

echo "=== Шаг 1. Проверка и установка окружения ==="

if ! command -v python3 &> /dev/null
then
    echo "Python3 не найден. Установите Python3 и повторите попытку."
    exit 1
fi

if [ ! -d "venv" ]; then
    echo "Создаю виртуальное окружение..."
    python3 -m venv venv
fi

source venv/bin/activate

echo "Устанавливаю зависимости..."
pip install --quiet pandas requests

echo "=== Шаг 2. Загрузка данных ==="

DATA_DIR="data"
DATA_FILE="$DATA_DIR/data.csv"
DATA_URL="https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"

mkdir -p $DATA_DIR

if [ ! -f "$DATA_FILE" ]; then
    echo "Загружаю данные..."
    curl -s $DATA_URL -o $DATA_FILE
else
    echo "Файл данных уже существует."
fi

echo "=== Шаг 3. Запуск аналитического Python-скрипта ==="

python3 << EOF
import pandas as pd

df = pd.read_csv("$DATA_FILE")

print("Размер датасета:", df.shape)
print("Средние значения числовых колонок:")
print(df.mean(numeric_only=True))
EOF

echo "=== Скрипт выполнен успешно ==="
Add bash automation script
