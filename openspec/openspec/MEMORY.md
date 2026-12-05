## 2026-12-06 — намазы: официальное время КМДБ + Аюб + бар по центру

- Времена теперь из официального API: `https://api.muftyat.kz/prayer-times/<год>/<широта>/<долгота>` (расписание ДУМК КЗ, то же, что azan.kz/namaz.muftyat.kz). `get_times.py` сначала дергает его, `salat` остаётся fallback. Для Астаны сегодня: Fajr 06:20, Zuhr 12:10, Asr 14:27, Maghrib 16:13, Isha 17:50.
- Чтец: в `fetch_reciters.py` Мухаммад Аюб (محمد أيوب, mp3quran id 109) сортируется первым, поэтому он выбран по умолчанию (r2 — «تلاوة مميزة»).
- Виджет: `showIcon=false` (иконка убрана), в баре только `Fajr 01:34`; перенесён из `rightWidgets` в `centerWidgets` (после часов).
- Патч: `dotfiles/patches/prayertimes-enhanced.patch` + README (обновил зависимость и порядок применения).

