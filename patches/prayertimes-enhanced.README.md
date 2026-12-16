# Prayer Times Enhanced (DMS plugin)

Виджет намазов: Dankbar + вкладка и карточка в Dashboard.

## Установка

```bash
dms plugins install prayerTimesEnhanced
python3 -m pip install --user --break-system-packages salat   # только fallback
```

`salat` — только bootstrap-расчёт на самый первый запуск без сети. После
первого успешного запроса официальное расписание кэшируется локально на год,
и `salat` больше не используется.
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

## Смена города

Проще всего одной командой:

```bash
cd ~/.config/dms/plugins/prayerTimesEnhanced
python3 set_city.py "Алматы"          # перезапустит DMS
python3 set_city.py --list "Актобе"   # если совпадений несколько
python3 set_city.py --pick 1 "Актобе"
```

Скрипт находит ближайший официальный населённый пункт в справочнике
api.muftyat.kz (5694 записи) и прописывает его координаты в
`~/.config/dms/plugin_settings.json`.

Вручную: DMS → Settings → Plugins → Prayer Times Enhanced → Location &
Timezone. Можно вводить любые координаты — `get_times.py` сам подтянет
ближайший город из справочника (раньше произвольные координаты давали 404).
`Auto Detect Location` использует ip-api.com: при включённом VPN он покажет
город VPN-выхода, поэтому в поездках надёжнее ручной выбор.

## Офлайн-таблица

API муфтията отдаёт **весь год сразу** (365 дней), а не месяц. Плагин
кэширует его в
`~/.cache/dms/prayerTimesEnhanced/.muftyat-<год>-<широта>-<долгота>.json`
(~68 КБ) и дальше читает офлайн. В декабре автоматически подтягивается
следующий год, поэтому 1 января интернет не нужен. Для каждого города свой
файл; старые можно удалять.

Вне Казахстана официального расписания ДУМК нет (справочник вернёт пусто) —
плагин оставит последний официальный кэш.

Виджет в баре стоит по центру (`barConfigs[default].centerWidgets`),
показывает только «Фаджр 01:26». В Dashboard добавлены вкладка и карточка
(`dashTabs` / `dashCards` → `plugin_prayerTimesEnhanced`).

## Патч

`prayertimes-enhanced.patch`:

- **get_times.py** — официальный API муфтията; ответ за год кэшируется в
  `.muftyat-<год>-<широта>-<долгота>.json` рядом с `cache.json` и читается
  офлайн. Если API недоступен, существующий официальный `cache.json` не
  перезаписывается (salat — только первый запуск без кэша), поэтому время
  намаза не «прыгает» в течение дня;
- **fetch_reciters.py** — Мухаммад Аюб (محمد أيوب, бывший имам мечети
  Пророка в Медине) первым в списке чтецов;
- **PrayerWidget.qml** — `showIcon` (по умолчанию иконка скрыта), повторный
  запрос после загрузки настроек, и **одно уведомление на намаз**: за
  `notifyMinutes` минут до него (при `0` — в момент намаза). В момент намаза
  второго уведомления больше нет, только азан (если включён);
- **PrayerSettings.qml** — тексты настроек приведены к новому поведению.

После `dms plugins update`:

```bash
cd ~/.config/dms/plugins/prayerTimesEnhanced
git apply ~/dotfiles/patches/prayertimes-enhanced.patch
rm -f ~/.cache/dms/prayerTimesEnhanced/cache.json
systemctl --user restart dms
```
