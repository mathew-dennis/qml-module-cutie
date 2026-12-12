import QtQuick
import QtQuick.Templates as T
import Cutie

T.Dialog {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    padding: 15

    background: Rectangle {
        radius: 10
        color: Atmosphere.secondaryAlphaColor
        border.width: 1
        border.color: Atmosphere.primaryAlphaColor
    }

    header: Label {
        visible: control.title.length > 0
        text: control.title
        padding: 15
        font.pixelSize: 17
        elide: Label.ElideRight
    }

    footer: DialogButtonBox {
        visible: count > 0
    }

    T.Overlay.modal: Rectangle { color: "#80000000" }
    T.Overlay.modeless: Rectangle { color: "transparent" }
}