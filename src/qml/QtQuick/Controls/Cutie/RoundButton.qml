import QtQuick
import QtQuick.Templates as T
import Cutie

T.RoundButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 10
    font.pixelSize: 15
    font.family: "Lato"

    background: Rectangle {
        implicitWidth: 40
        implicitHeight: 40
        radius: control.radius
        color: Atmosphere.primaryColor
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: Atmosphere.secondaryColor
            opacity: control.down || control.checked ? 0.75 : 0
        }
        opacity: control.enabled ? 1 : 0.5
    }

    contentItem: Text {
        text: control.text
        font: control.font
        color: Atmosphere.textColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
}
