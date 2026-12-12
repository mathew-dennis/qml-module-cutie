import QtQuick
import QtQuick.Templates as T
import Cutie

T.SplitView {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)

    handle: Rectangle {
        implicitWidth: 4
        implicitHeight: 4
        color: T.SplitHandle.pressed ? Atmosphere.accentColor
               : (T.SplitHandle.hovered ? Atmosphere.secondaryAlphaColor : Atmosphere.primaryAlphaColor)
    }
}
