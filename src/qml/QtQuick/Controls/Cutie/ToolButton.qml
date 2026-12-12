import QtQuick
import QtQuick.Templates as T
import Cutie

T.ToolButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 8
    font.pixelSize: 15
    font.family: "Lato"

    background: Rectangle {
        implicitWidth: 40
        implicitHeight: 40
        radius: 5
        color: Atmosphere.secondaryAlphaColor
        opacity: control.down || control.checked ? 1 : (control.hovered ? 0.5 : 0)
    }

    contentItem: Text {
        text: control.text
        font: control.font
        color: control.checked ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
}
