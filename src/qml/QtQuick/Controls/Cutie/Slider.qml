import QtQuick
import QtQuick.Templates as T
import Cutie

T.Slider {
    id: control
    implicitWidth: horizontal ? 200 : 40
    implicitHeight: horizontal ? 40 : 200
    padding: 10

    background: Rectangle {
        x: control.leftPadding + (control.horizontal ? 0 : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal ? (control.availableHeight - height) / 2 : 0)
        width: control.horizontal ? control.availableWidth : 3
        height: control.horizontal ? 3 : control.availableHeight
        radius: 2
        color: Atmosphere.primaryAlphaColor
    }

    handle: Rectangle {
        x: control.leftPadding + (control.horizontal
            ? control.visualPosition * (control.availableWidth - width)
            : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal
            ? (control.availableHeight - height) / 2
            : control.visualPosition * (control.availableHeight - height))
        width: 20
        height: 20
        radius: 10
        color: Atmosphere.textColor
    }
}
