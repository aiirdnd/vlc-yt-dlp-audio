# vlc-yt-dlp-audio

Минималистичный Lua-скрипт плейлиста для **VLC Media Player**, который позволяет открывать ссылки на YouTube (и другие поддерживаемые сайты) напрямую в плеере и воспроизводить только аудиопоток в максимальном качестве (`bestaudio`) через **yt-dlp**.

## Особенности
* **Только звук (`-f bestaudio`)**: экономит трафик и ресурсы, идеально подходит для фонового прослушивания музыки, лекций и подкастов в VLC.
* **Без лишних зависимостей**: не требует сторонних JSON-библиотек и сложных настроек парсинга.
* **Логирование ошибок**: при сбое вывода потока сохраняет диагностику `yt-dlp` в `/tmp/vlc_ytdlp.log`.

## Требования
* Установленный **VLC Media Player** (версии 3.0+).
* Установленный **yt-dlp** (для macOS рекомендуется установка через Homebrew: `brew install yt-dlp`).

## Установка

### macOS (Apple Silicon / Homebrew)
1. Создайте папку для пользовательских скриптов VLC (если её нет) и скачайте `yt-dlp.lua`:
   ```bash
   mkdir -p ~/Library/Application\ Support/org.videolan.vlc/lua/playlist/
   curl -fsSL https://githubusercontent.com -o ~/Library/Application\ Support/org.videolan.vlc/lua/playlist/yt-dlp.lua
   ```
2. Если ваш `yt-dlp` установлен не в `/opt/homebrew/bin/yt-dlp` (например, на Mac с процессором Intel путь `/usr/local/bin/yt-dlp`), откройте `yt-dlp.lua` и поправьте путь в строке `local cmd = ...`.
3. Полностью перезапустите VLC (**Cmd + Q**).

### Linux
1. Скопируйте `yt-dlp.lua` в каталог `~/.local/share/vlc/lua/playlist/`.
2. Замените `/opt/homebrew/bin/yt-dlp` в файле `yt-dlp.lua` на `yt-dlp` (или `/usr/bin/yt-dlp`).
3. Перезапустите VLC.

### Windows
1. Скопируйте `yt-dlp.lua` в `%APPDATA%\vlc\lua\playlist\`.
2. Убедитесь, что `yt-dlp.exe` добавлен в системную переменную `PATH`, и замените `/opt/homebrew/bin/yt-dlp` в скрипте на `yt-dlp` (а также уберите или замените путь лога `2>/tmp/vlc_ytdlp.log` на `2>NUL`).
3. Перезапустите VLC.

## Использование
1. Откройте VLC и нажмите **Cmd + N** (или *Файл → Открыть источник сети*).
2. Вставьте ссылку на видео с YouTube и нажмите **Открыть**.

## Устранение неполадок
Если воспроизведение не начинается, проверьте лог выполнения `yt-dlp` в Терминале:
```bash
cat /tmp/vlc_ytdlp.log
```
При ошибках доступа (HTTP 403 или требование подтвердить, что вы не бот) обновите `yt-dlp` (`brew upgrade yt-dlp`) или добавьте в команду внутри скрипта флаг `--cookies-from-browser chrome` (либо `safari` / `firefox`).
