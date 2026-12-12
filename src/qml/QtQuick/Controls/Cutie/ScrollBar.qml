import QtQuick
import QtQuick.Templates as T
import Cutie

T.ScrollBar {
    id: control
    implicitWidth: 6
    implicitHeight: 6
    padding: 2
    visible: control.policy !== T.ScrollBar.AlwaysOff

    contentItem: Rectangle {
        implicitWidth: 4
        implicitHeight: 4
        radius: 2
        color: Atmosphere.textColor
        opacity: control.pressed ? 0.6 : (control.active ? 0.4 : 0)
        Behavior on opacity { NumberAnimation { duration: 200 } }
    }
}
