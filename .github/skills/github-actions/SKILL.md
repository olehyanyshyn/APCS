---
name: github-actions
description: Створюй і перевіряй GitHub Actions workflow для кросплатформного Python CI на Ubuntu, Windows і macOS.
---

# GitHub Actions

Застосовуй цю skill, коли потрібно налаштувати або перевірити GitHub Actions workflow для проєкту.

## Очікуваний результат

Створи `.github/workflows/ci.yml` з такими вимогами:

- Тригери `push` і `pull_request` лише для гілок `develop` та `master`.
- Одна job із матрицею:

  ```yaml
  strategy:
    fail-fast: false
    matrix:
      os: [ubuntu-latest, windows-latest, macos-latest]
  ```

- Job використовує `runs-on: ${{ matrix.os }}`.
- Кроки виконуються в такому порядку:
  1. Checkout репозиторію через `actions/checkout`.
  2. Налаштування Python через `actions/setup-python@v5` з `python-version: "3.12"`.
  3. Запуск CI-скрипту для платформи:
     - Windows: `ci.bat` із `shell: cmd`.
     - Ubuntu/macOS: `./ci.sh` із `shell: bash`.
  4. Завантаження `dist/` через `actions/upload-artifact@v4`, з `name: hello-${{ matrix.os }}` і `if-no-files-found: error`.

У `run`-кроках workflow запускай лише `ci.sh` або `ci.bat`. Не запускай із workflow напряму `python`, `pip`, `pytest` чи інші команди проєкту. Не додавай до workflow секрети чи їхні посилання.

## Правила роботи

1. Перевір наявний workflow перед змінами. Не перезаписуй його без огляду вмісту.
2. Зберігай наявні налаштування, які не конфліктують із цими вимогами. Якщо знайдено конфлікт, повідом про нього замість мовчазного перезапису.
3. Переконайся, що workflow викликає CI-скрипти, а не дублює їхню логіку.
4. Не додавай у workflow рядків, що містять слова `token`, `password` або `secret` (без урахування регістру).
5. Після змін покажи diff або список змінених файлів і результати перевірок.

## Перевірки

- Переконайся, що `.github/workflows/ci.yml` є валідним YAML. Використай `actionlint`, якщо він доступний; інакше розбери файл PyYAML, наприклад:

  ```text
  python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
  ```

- Переконайся, що матриця містить `ubuntu-latest`, `windows-latest` і `macos-latest`, а також `fail-fast: false`.
- Переконайся, що workflow має обидва тригери для гілок `develop` і `master`.
- Переконайся, що для Windows задано `shell: cmd` і запускається `ci.bat`, а для інших ОС задано `shell: bash` і запускається `./ci.sh`.
- Переконайся, що всі `run`-кроки містять лише запуск відповідного CI-скрипту, а крок завантаження має вказані action, шлях, унікальне ім'я та поведінку `if-no-files-found: error`.
- Переконайся, що вміст workflow не містить слів `token`, `password` або `secret` (без урахування регістру).

## Типова помилка

Якщо на Linux/macOS запуск `./ci.sh` завершується помилкою доступу, перевір executable-біт скрипту. Якщо він відсутній, познач його виконуваним у Git командою `git update-index --chmod=+x ci.sh`, потім повтори відповідну перевірку. Не обходь проблему запуском інтерпретатора Python або дублюванням CI-команд у workflow.

## Приклад

Вхід:

```text
Налаштуй GitHub Actions для наявного кросплатформного Python CI.
```

Очікуваний результат:

```text
.github/workflows/ci.yml валідний
Матриця містить ubuntu-latest, windows-latest і macos-latest
Workflow запускає ci.sh або ci.bat та завантажує dist/
Перевірки пройшли
```
