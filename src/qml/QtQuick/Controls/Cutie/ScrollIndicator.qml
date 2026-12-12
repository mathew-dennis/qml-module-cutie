import QtQuick
import QtQuick.Templates as T
import Cutie

T.ScrollIndicator {
    id: control
    implicitWidth: 6
    implicitHeight: 6
    padding: 2

    contentItem: Rectangle {
        implicitWidth: 4
        implicitHeight: 4
        radius: 2
        color: Atmosphere.textColor
        opacity: control.active ? 0.45 : 0
        Behavior on opacity { NumberAnimation { duration: 200 } }
    }
}
