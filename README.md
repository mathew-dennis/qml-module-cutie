# Cutie QML module

[![CircleCI](https://dl.circleci.com/status-badge/img/gh/cutie-shell/qml-module-cutie/tree/cutie.svg?style=svg)](https://dl.circleci.com/status-badge/redirect/gh/cutie-shell/qml-module-cutie/tree/cutie)

This module provides custom UI components and QML-accessible interfaces for Cutie UI/UX.

## Building and installing

```
mkdir build
cd build
cmake ..
make
sudo make install
```

## Troubleshooting
None

## Qt Quick Controls style

The module also ships a `Cutie` Qt Quick Controls style (`src/qml/QtQuick/Controls/Cutie`)
that follows the active Atmosphere. Apps keep using plain `import QtQuick.Controls`.
Select it with any of:

```
QT_QUICK_CONTROLS_STYLE=Cutie ./app
./app -style Cutie
QQuickStyle::setStyle("Cutie");
```

Implemented: Button, Label, Switch, Slider, TextField, TextArea, ApplicationWindow, Page,
ItemDelegate, ScrollBar, ScrollView, Popup, Dialog, ComboBox, TabBar, TabButton, SpinBox,
BusyIndicator. Other controls fall back to the Basic style.
