import QtQuick
import QtQuick.Templates as T
import Cutie

T.ItemDelegate {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 15
    font.pixelSize: 15
    font.family: "Lato"

    background: Rectangle {
        anchors.fill: parent
        anchors.margins: 5
        radius: 5
        color: Atmosphere.secondaryAlphaColor
        opacity: control.highlighted || control.down ? 1 : 0
    }

    contentItem: Text {
        text: control.text
        font: control.font
        color: Atmosphere.textColor
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
    }
}
