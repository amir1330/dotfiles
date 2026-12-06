## 2026-12-06 — DMS Files UI pass

- Окно 1200x800, содержимое scale 1.15; `surfaceColor: Theme.surfaceContainer` (раньше окно было прозрачным из-за floating surface); StyledRect без margins/radius; border_size=0 в правиле Hyprland.
- Убраны все анимации: `duration:` в DmsFileManager.qml → 0.
- Путь сверху: showFullPath читается из настроек (был жёстко false), headerPosition=top, header 26px, шрифт +5.
- Невидимый текст на светлой теме: делегаты использовали жёсткий белый `_surfaceText`; теперь берут Theme.surfaceText/primary из root.
- cellSize 120, подписи +5/+6, Text.Wrap; popupColor тема вместо #3E2A4D, попап 280.
- Патч обновлён (835 строк), настройки в plugin_settings.json.

