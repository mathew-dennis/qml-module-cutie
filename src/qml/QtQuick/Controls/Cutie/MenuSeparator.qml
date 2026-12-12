import QtQuick
import QtQuick.Templates as T
import Cutie

T.MenuSeparator {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 0
    topPadding: 6
    bottomPadding: 6

    contentItem: Rectangle {
        implicitWidth: 200
        implicitHeight: 1
        color: Atmosphere.primaryAlphaColor
    }
}
