# Prayer Times Enhanced (DMS plugin)

Виджет намазов: Dankbar + вкладка и карточка в Dashboard.

## Установка

```bash
dms plugins install prayerTimesEnhanced
python3 -m pip install --user --break-system-packages salat
```

`salat` — офлайн-расчёт времён; плагин вызывает `python3 get_times.py`.
Архивный `pip` на Arch помечен externally-managed, поэтому нужен
`--break-system-packages` (ставится в `~/.local`, системный Python не
трогается). Для звуков азана/Корана нужен `mpv`, `ffplay` или `cvlc`.

## Настройки (локально, не в dotfiles)

`~/.config/dms/plugin_settings.json` → ключ `prayerTimesEnhanced`:

```json
{
  "autoLocation": false,
  "latitude": "51.133333",
  "longitude": "71.433333",
  "timeZoneOffset": "5",
  "calcMethod": "mwl",
  "asrMethod": "standard"
}
```

Город/метод меняются и в UI: DMS Settings → Plugins → Prayer Times →
Settings.

## Патч

`prayertimes-enhanced-fetch.patch` — гонка при старте: виджет создаётся
раньше, чем DMS отдаёт `pluginData`, поэтому первый запрос уходил с
дефолтным методом (`egypt`), а повторный блокировался флагом `fetching`,
и кэш висел час с неправильными временами. Патч ставит повторный запрос
в очередь и выполняет его после завершения первого.

После `dms plugins update`:

```bash
cd ~/.config/dms/plugins/prayerTimesEnhanced
git apply ~/dotfiles/patches/prayertimes-enhanced-fetch.patch
systemctl --user restart dms
```
