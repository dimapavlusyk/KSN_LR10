#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Створення дерева каталогів
mkdir -p "$ROOT/EEE/GR1" "$ROOT/FFF" "$ROOT/JJJ/GR2"

echo "$EMAIL" > "$ROOT/EEE/GR1/$FIRSTNAME.txt"
echo "$GROUP $DATE" > "$ROOT/JJJ/GR2/$SURNAME.txt"

# Структура за шаблоном GitHub
mkdir -p "$ROOT/DEE/GR1" "$ROOT/SEE" "$ROOT/SSS/GR2"

cp "$ROOT/EEE/GR1/$FIRSTNAME.txt" "$ROOT/DEE/"
cp "$ROOT/JJJ/GR2/$SURNAME.txt" "$ROOT/SSS/"

cp "$ROOT/DEE/$FIRSTNAME.txt" "$ROOT/DEE/GR1/"
cp "$ROOT/SSS/$SURNAME.txt" "$ROOT/SSS/GR2/"

# 10. Копіювання файлів
cp "$ROOT/EEE/GR1/$FIRSTNAME.txt" "$ROOT/"
cp "$ROOT/JJJ/GR2/$SURNAME.txt" "$ROOT/"

# 11. Перевірка електронної пошти
if grep -Eq '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' "$ROOT/$FIRSTNAME.txt"; then
    echo "Email правильний: $EMAIL"
else
    echo "Email неправильний"
    exit 1
fi

# 13. Пошук помилок 404
echo "Повідомлення про помилки 404:"
grep -E 'HTTP/[0-9.]+" 404 ' "$LOGFILE" || true

COUNT=$(grep -Ec 'HTTP/[0-9.]+" 404 ' "$LOGFILE" || true)
echo "Кількість 404: $COUNT"

echo "Роботу виконано"
