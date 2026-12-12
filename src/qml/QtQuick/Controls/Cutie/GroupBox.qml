import QtQuick
import QtQuick.Templates as T
import Cutie

T.GroupBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding,
                            implicitLabelWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    padding: 12
    topPadding: padding + (implicitLabelWidth > 0 ? implicitLabelHeight + spacing : 0)
    spacing: 6
    font.pixelSize: 15
    font.family: "Lato"

    label: Text {
        x: control.leftPadding
        width: control.availableWidth
        text: control.title
        font.family: control.font.family
        font.pixelSize: control.font.pixelSize
        font.bold: true
        color: Atmosphere.textColor
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        y: control.topPadding - control.bottomPadding
        width: parent.width
        height: parent.height - control.topPadding + control.bottomPadding
        radius: 5
        color: Atmosphere.primaryAlphaColor
        border.width: 1
        border.color: Atmosphere.secondaryAlphaColor
    }
}
