import QtQuick
import QtQuick.Templates as T
import Cutie

T.TabButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 10
    font.pixelSize: 15
    font.family: "Lato"

    contentItem: Text {
        text: control.text
        font: control.font
        color: control.checked ? Atmosphere.accentColor : Atmosphere.textColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: 5
        color: Atmosphere.secondaryAlphaColor
        opacity: control.checked || control.down ? 1 : 0
    }
}