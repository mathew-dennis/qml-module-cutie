import QtQuick
import QtQuick.Templates as T
import Cutie

T.Switch {
    id: control
    implicitWidth: 75
    implicitHeight: 40
    padding: 10

    background: Rectangle {
        anchors.centerIn: parent
        width: control.availableWidth
        height: 3
        radius: 2
        color: Atmosphere.primaryAlphaColor
    }

    indicator: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: (control.height - height) / 2
        width: 20
        height: 20
        radius: 10
        color: control.checked ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
        Behavior on x { enabled: !control.down; NumberAnimation { duration: 100 } }
    }
}
