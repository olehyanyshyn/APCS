# Використання

## Запуск агента

1. Відкрийте папку репозиторію у VS Code.
2. Відкрийте Copilot Chat.
3. Виберіть агента `build-engineer`.
4. Виконайте `/init` для створення проєкту.
5. Виконайте `/check` для окремої перевірки результату.

## Локальна збірка та перевірка

Запустіть CI-скрипт для своєї платформи:

```bash
# Linux/macOS
./ci.sh
```

```bat
:: Windows
ci.bat
```

## Запуск Hello World

Запуск зібраного файлу:

```bash
# Linux/macOS
python3 dist/hello.py
```

```bat
:: Windows
python dist\hello.py
```

Або запустіть локальний скрипт, який підготує середовище та виконає `src/hello.py`:

```bash
# Linux/macOS
./run.sh
```

```bat
:: Windows
run.bat
```

## Запуск тестів

```bash
# Linux/macOS
.venv/bin/python -m pytest -v
```

```bat
:: Windows
.venv\Scripts\python -m pytest -v
```
