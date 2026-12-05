# Prayer Times Enhanced (DMS plugin)

Виджет намазов: Dankbar + вкладка и карточка в Dashboard.

## Установка

```bash
dms plugins install prayerTimesEnhanced
python3 -m pip install --user --break-system-packages salat   # только fallback
```

`salat` — офлайн-расчёт, нужен только если API муфтията недоступен.
Основные времена берутся из официального API ДУМК Казахстана:
`https://api.muftyat.kz/prayer-times/<год>/<широта>/<долгота>`
(то же расписание, что на namaz.muftyat.kz и azan.kz).
Для звуков азана/Корана нужен `mpv`, `ffplay` или `cvlc`.

## Настройки (локально, не в dotfiles)

`~/.config/dms/plugin_settings.json` → ключ `prayerTimesEnhanced`:

```json
{
  "autoLocation": false,
  "latitude": "51.133333",
  "longitude": "71.433333",
  "timeZoneOffset": "5",
  "showIcon": false,
  "iconOnly": false
}
```

Виджет в баре стоит по центру (`barConfigs[default].centerWidgets`),
показывает только «Фаджр 01:26». В Dashboard добавлены вкладка и карточка
(`dashTabs` / `dashCards` → `plugin_prayerTimesEnhanced`).

## Патч

`prayertimes-enhanced.patch`:

- **get_times.py** — сначала официальный API муфтията (метод/ашр не нужны),
  `salat` остаётся запасным вариантом;
- **fetch_reciters.py** — Мухаммад Аюб (محمد أيوب, бывший имам мечети
  Пророка в Медине) первым в списке чтецов;
- **PrayerWidget.qml** — `showIcon` (по умолчанию иконка скрыта), плюс
  повторный запрос после загрузки настроек (иначе первый fetch уходил с
  дефолтным методом и кэш висел час).

После `dms plugins update`:

```bash
cd ~/.config/dms/plugins/prayerTimesEnhanced
git apply ~/dotfiles/patches/prayertimes-enhanced.patch
rm -f ~/.cache/dms/prayerTimesEnhanced/cache.json
systemctl --user restart dms
```
