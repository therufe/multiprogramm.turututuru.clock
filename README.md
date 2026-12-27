# плазмоид часов Мультипрограмма для KDE Plasma 6

## требования

- KDE Plasma 6
- Qt 6 Multimedia (`qt6-multimedia` в арче, `qt6-multimedia` / `libQt6Multimedia6` в других)

## установка

```bash
kpackagetool6 --type Plasma/Applet --install ./multiprogramm.turututuru.clock
```

также можно скопировать директорию:

```bash
cp -r multiprogramm.turututuru.clock ~/.local/share/plasma/plasmoids/multiprogramm.turututuru.clock
```

для обновления уже установленной версии:

```bash
kpackagetool6 --type Plasma/Applet --upgrade ./multiprogramm.turututuru.clock
```

удаление:

```bash
kpackagetool6 --type Plasma/Applet --remove multiprogramm.turututuru.clock
```


после установки добавь виджет «Multiprogramm Clock» на рабочий стол.  

звук изначально отключен.  
включить его можно через контекстное меню виджета → «Настроить Multiprogramm Clock…» → «General» → «Воспроизводить звук при клике на виджет».