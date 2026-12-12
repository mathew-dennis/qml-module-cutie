import QtQuick
import QtQuick.Templates as T
import Cutie

T.RangeSlider {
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

        Rectangle {
            x: control.horizontal ? control.first.visualPosition * parent.width : 0
            y: control.horizontal ? 0 : control.second.visualPosition * parent.height
            width: control.horizontal ? (control.second.visualPosition - control.first.visualPosition) * parent.width : parent.width
            height: control.horizontal ? parent.height : (control.first.visualPosition - control.second.visualPosition) * parent.height
            radius: 2
            color: Atmosphere.accentColor
        }
    }

    first.handle: Rectangle {
        x: control.leftPadding + (control.horizontal
            ? control.first.visualPosition * (control.availableWidth - width)
            : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal
            ? (control.availableHeight - height) / 2
            : control.first.visualPosition * (control.availableHeight - height))
        width: 20
        height: 20
        radius: 10
        color: control.first.pressed ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
    }

    second.handle: Rectangle {
        x: control.leftPadding + (control.horizontal
            ? control.second.visualPosition * (control.availableWidth - width)
            : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal
            ? (control.availableHeight - height) / 2
            : control.second.visualPosition * (control.availableHeight - height))
        width: 20
        height: 20
        radius: 10
        color: control.second.pressed ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
    }
}
