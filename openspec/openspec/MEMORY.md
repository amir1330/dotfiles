## 2026-12-06 — виджет намазов в DMS

- Поставил плагин `prayerTimesEnhanced` (Dankbar-виджет + вкладка и карточка в Dashboard). Зависимость: `python3 -m pip install --user --break-system-packages salat` (офлайн-расчёт, Arch PEP 668).
- Конфиг: `~/.config/dms/plugin_settings.json` → `prayerTimesEnhanced` (Astana 51.133333/71.433333, tz +5, calcMethod mwl, asr standard). Историч. кэши qs-shell/waybar показали, что город — Астана (Asia/Almaty).
- В `settings.json`: barConfigs[default].rightWidgets += `prayerTimesEnhanced`; добавлены `dashTabs`/`dashCards` (иначе дефолты не включат вкладку) → `plugin_prayerTimesEnhanced`.
- Баг плагина: первый fetch на старте уходил с дефолтным методом `egypt` (pluginData приходит позже), повторный блокировался `fetching` — кэш на час с неправильной методикой. Патч `dotfiles/patches/prayertimes-enhanced-fetch.patch` ставит refetch в очередь.
- Проверено: бар «Fajr 01:26», Dash → Prayer Times (Fajr 06:00, Dhuhr 12:05, Maghrib 16:08, Isha 18:02) — совпадает с Aladhan MWL.

