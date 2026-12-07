## 2026-12-07 — live kitty, клавиатура, Firefox

- Kitty: синк теперь делает `kitty @ --to unix:/tmp/kitty-<pid> set-colors --all --configured ~/.config/kitty/dank-theme.conf` для каждого сокета + SIGUSR1 fallback. Фон/ANSI/курсор меняются на лету; уже нарисованная строка starship — статичный текст, перекрасится только новым промптом.
- Внутренняя клавиатура: `/usr/local/bin/internal-kbd on|off|toggle|status` (bind/unbind `serio0` у atkbd), sudoers NOPASSWD. DMS-плагин `internalKeyboard` (bar widget, popout-кнопка, IPC target, `$mod+Shift+K`), добавлен в rightWidgets. Проверено: off убирает at-translated-set-2-keyboard, on возвращает.
- Firefox: live-цвета через Pywalfox (patch unsigned не грузится — release требует подпись; пробовал, откатил). Light-template Pywalfox жёстко даёт серый фон; в color7 подставлен тёплый `#c8c2ba`, чтобы chrome был ближе к DMS. Точный бежевый + live требует своего подписанного расширения/DevEdition.

