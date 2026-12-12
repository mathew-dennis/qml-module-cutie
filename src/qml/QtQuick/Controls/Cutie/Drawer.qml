import QtQuick
import QtQuick.Templates as T
import Cutie

T.Drawer {
    id: control
    parent: T.Overlay.overlay
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    padding: 10

    background: Rectangle {
        color: Atmosphere.secondaryAlphaColor
        border.width: 1
        border.color: Atmosphere.primaryAlphaColor
    }

    T.Overlay.modal: Rectangle { color: "#80000000" }
    T.Overlay.modeless: Rectangle { color: "transparent" }
}
