# archive

tar, zip и unzip для Windows через tar из Windows (bsdtar), с привычными опциями и сообщениями.

| field | value |
|---|---|
| kind | cli |
| version | 0.1.0 |
| category | system |
| bin | `tar` `unzip` `zip` |
| license | MIT |

```bat
tar -czf backup.tgz C:\work\site
tar -tvf backup.tgz
zip -r site.zip site -x "*.log"
unzip -l site.zip
unzip -d C:\deploy -o site.zip
```

Пакет [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin) — Unix-подобного окружения для Windows на batch.

## Команды

| команда | опции | как |
|---|---|---|
| `tar` | опции bsdtar: `-c -x -t -v -f -z -j -J -C --exclude` и другие | `%SystemRoot%\System32\tar.exe`, который есть в Windows с 10 1803; `tar` из Git или MSYS раньше в `PATH` не мешает |
| `zip` | `-r -q -0..-9 -x` | создаёт архив или дополняет существующий; печатает строки `adding:` |
| `unzip` | `-l -o -n -q -d -x`, файлы для извлечения | печатает строки `Archive:`, `creating:` и `inflating:` или список с размерами, датами и именами |

## Ограничения

- `zip` добавляет папки целиком (с `-r` или без), а повторно добавленный файл сохраняется второй раз; `-u`, `-d`, `-m` и `-j` нет.
- `unzip` не спрашивает перед перезаписью: перезаписывает или, с `-n`, оставляет.
- Даты в `unzip -l` — от bsdtar, месяц на языке Windows.

## Установка

```bat
batget install archive
```

## Состояние

Работает. Тест из `test/` гоняется в CI на модульных и собранных командах.

## Лицензия

MIT, см. [LICENSE.md](LICENSE.md). English: [README.md](README.md).
