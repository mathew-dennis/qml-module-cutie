import QtQuick
import QtQuick.Templates as T
import Cutie

T.ToolBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    padding: 4

    background: Rectangle {
        implicitHeight: 44
        color: Atmosphere.secondaryAlphaColor

        Rectangle {
            width: parent.width
            height: 1
            anchors.bottom: parent.bottom
            color: Atmosphere.primaryAlphaColor
        }
    }
}
