# vlc-yt-dlp-audio

Минималистичный Lua-скрипт плейлиста для **VLC Media Player**, который позволяет открывать ссылки на YouTube (и другие поддерживаемые сайты) напрямую в плеере и воспроизводить только аудиопоток в максимальном качестве (`bestaudio`) через **yt-dlp**.

## Особенности
* **Только звук (`-f bestaudio`)**: экономит трафик и ресурсы, подходит для фонового прослушивания музыки, лекций и подкастов в VLC.
* **Без лишних зависимостей**: не требует сторонних JSON-библиотек и сложного парсинга.
* **Логирование ошибок**: при сбое вывода потока сохраняет диагностику `yt-dlp` в `/tmp/vlc_ytdlp.log`.

## Требования и установка yt-dlp

Для работы скрипта необходимы **VLC Media Player** (версии 3.0+) и актуальная версия утилиты **yt-dlp**.

### 1. Установка yt-dlp

#### macOS
Рекомендуется установка через менеджер пакетов [Homebrew](https://brew.sh):
```bash
brew install yt-dlp
```
*(Для обновления уже установленной версии используйте `brew upgrade yt-dlp`).*

#### Linux (Ubuntu / Debian и др.)
Установите официальный бинарный файл в `/usr/local/bin/`:
```bash
sudo curl -L https://github.com -o /usr/local/bin/yt-dlp
sudo chmod a+rx /usr/local/bin/yt-dlp
```
*(Или через `pipx install yt-dlp` / `python3 -m pip install -U yt-dlp`).*

#### Windows
Через встроенный менеджер пакетов `winget`:
```powershell
winget install yt-dlp.yt-dlp
```
*(Либо через Scoop: `scoop install yt-dlp`, или скачав `yt-dlp.exe` со страницы релизов GitHub и добавив путь к нему в системную переменную `PATH`).*

---

### 2. Установка скрипта в VLC

#### macOS (Apple Silicon / Homebrew)
1. Создайте папку для пользовательских скриптов VLC (если её нет) и скачайте `yt-dlp.lua`:
   ```bash
   mkdir -p ~/Library/Application\ Support/org.videolan.vlc/lua/playlist/
   curl -fsSL https://raw.githubusercontent.com/aiirdnd/vlc-yt-dlp-audio/main/yt-dlp.lua -o ~/Library/Application\ Support/org.videolan.vlc/lua/playlist/yt-dlp.lua
   ```
2. Если ваш `yt-dlp` установлен не в `/opt/homebrew/bin/yt-dlp` (например, на Mac с процессором Intel путь `/usr/local/bin/yt-dlp`), откройте `yt-dlp.lua` и поправьте путь в строке `local cmd = ...`.
3. Полностью перезапустите VLC (**Cmd + Q**).

#### Linux
1. Скопируйте `yt-dlp.lua` в каталог `~/.local/share/vlc/lua/playlist/`.
2. Замените `/opt/homebrew/bin/yt-dlp` в файле `yt-dlp.lua` на `yt-dlp` (или `/usr/bin/yt-dlp`).
3. Перезапустите VLC.

#### Windows
1. Скопируйте `yt-dlp.lua` в `%APPDATA%\vlc\lua\playlist\`.
2. Убедитесь, что `yt-dlp.exe` добавлен в системную переменную `PATH`, и замените `/opt/homebrew/bin/yt-dlp` в скрипте на `yt-dlp` (а также замените `2>/tmp/vlc_ytdlp.log` на `2>NUL`).
3. Перезапустите VLC.

## Использование
1. Откройте VLC и нажмите **Cmd + N** (или *Файл → Открыть источник сети*).
2. Вставьте ссылку на видео с YouTube и нажмите **Открыть**.

## Устранение неполадок
Если воспроизведение не начинается, проверьте лог выполнения `yt-dlp` в Терминале:
```bash
cat /tmp/vlc_ytdlp.log
```
При ошибках доступа (HTTP 403 или требование подтвердить, что вы не бот) обновите `yt-dlp` или добавьте в команду внутри скрипта флаг `--cookies-from-browser chrome` (либо `safari` / `firefox`).
