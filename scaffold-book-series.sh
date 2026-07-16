#!/usr/bin/env bash
# Засев новой книжной серии «наработками» из курса DevOps.
# Копирует в целевой проект переиспользуемое: движок ридера (index/reader.html),
# пустой манифест files.json, правила написания (AUTHORING-CONVENTIONS.md) и
# шаблон деплоя (deploy-pxhome.sh). Контент книг НЕ копируется.
#
# ИСТОЧНИК ПРАВДЫ — этот devops-репозиторий. Используй скрипт в дальнейшем:
#   • для создания новой серии (web-testing и т.п.);
#   • для подтягивания обновлений движка в существующую серию (--force).
#
# Использование:
#   ./scaffold-book-series.sh <путь-к-проекту> [--force]
#
# По умолчанию НЕ перезаписывает уже существующие файлы (аддитивно, безопасно).
# --force перезаписывает движок (index/reader.html) — ВНИМАНИЕ: сотрёт правки
# COURSE_NAMES/COURSE_PARTS/«Об авторе» в целевом проекте, их надо будет применить
# заново. files.json с контентом не трогается никогда.
set -euo pipefail

FORCE=0
TGT=""
for a in "$@"; do
  case "$a" in
    --force) FORCE=1 ;;
    -*) echo "Неизвестный флаг: $a" >&2; exit 2 ;;
    *) TGT="$a" ;;
  esac
done
if [ -z "$TGT" ]; then
  echo "Использование: $0 <путь-к-проекту> [--force]" >&2
  exit 2
fi

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_BOOKS="$ROOT_DIR/docs/books"
TGT_BOOKS="$TGT/docs/books"
SERIES="$(basename "$(cd "$TGT" 2>/dev/null && pwd || echo "$TGT")")"

mkdir -p "$TGT_BOOKS"

# copy_file <src> <dst> [executable]
copy_file() {
  local src="$1" dst="$2" exe="${3:-}"
  if [ -e "$dst" ] && [ "$FORCE" -ne 1 ]; then
    echo "  = пропуск (уже есть): ${dst#$TGT/}"
    return
  fi
  cp "$src" "$dst"
  [ -n "$exe" ] && chmod +x "$dst"
  if [ "$FORCE" -eq 1 ]; then echo "  ↻ перезаписан: ${dst#$TGT/}"; else echo "  + скопирован:  ${dst#$TGT/}"; fi
}

echo "→ Засев серии «$SERIES» из devops-наработок …"

# 1. Движок ридера (содержит пер-серийный конфиг COURSE_* — после копии кастомизируй)
copy_file "$SRC_BOOKS/index.html"  "$TGT_BOOKS/index.html"
copy_file "$SRC_BOOKS/reader.html" "$TGT_BOOKS/reader.html"

# 2. Правила написания (диаграммы/палитра, глоссарии, драллы, деплой)
copy_file "$ROOT_DIR/AUTHORING-CONVENTIONS.md" "$TGT/AUTHORING-CONVENTIONS.md"

# 3. Шаблон деплоя — с подстановкой SITE_DIR под имя серии
DEPLOY_DST="$TGT/deploy-pxhome.sh"
if [ -e "$DEPLOY_DST" ] && [ "$FORCE" -ne 1 ]; then
  echo "  = пропуск (уже есть): deploy-pxhome.sh"
else
  sed "s/SITE_DIR:-devops\.adelfos\.ru/SITE_DIR:-${SERIES}.adelfos.ru/" \
      "$ROOT_DIR/deploy-pxhome.sh" > "$DEPLOY_DST"
  chmod +x "$DEPLOY_DST"
  echo "  + шаблон деплоя: deploy-pxhome.sh (SITE_DIR=${SERIES}.adelfos.ru — проверь CTID/домен)"
fi

# 4. Пустой манифест — только если контента ещё нет (никогда не затираем книги)
if [ -e "$TGT_BOOKS/files.json" ]; then
  echo "  = пропуск (уже есть): docs/books/files.json"
else
  printf '{\n  "courses": {}\n}\n' > "$TGT_BOOKS/files.json"
  echo "  + пустой манифест: docs/books/files.json"
fi

cat <<EOF

✓ Готово. Дальше в проекте «$SERIES»:
  1. Открой docs/books/index.html и reader.html → поправь COURSE_NAMES / COURSE_ALIASES /
     COURSE_PARTS, <title>, блок «Об авторе» под свою серию.
  2. Пиши книги по AUTHORING-CONVENTIONS.md (папка NN-slug: book.md, chapter-*.md, glossary.md),
     добавляй их в files.json (ключ courses).
  3. Проверь SITE_DIR/CTID в deploy-pxhome.sh, затем деплой: ./deploy-pxhome.sh
EOF
