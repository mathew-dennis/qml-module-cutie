import QtQuick
import QtQuick.Templates as T
import Cutie

T.ToolTip {
    id: control
    x: parent ? (parent.width - implicitWidth) / 2 : 0
    y: -implicitHeight - 6
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    margins: 6
    padding: 8
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent | T.Popup.CloseOnReleaseOutsideParent
    font.pixelSize: 13
    font.family: "Lato"

    contentItem: Text {
        text: control.text
        font: control.font
        color: Atmosphere.textColor
        wrapMode: Text.Wrap
    }

    background: Rectangle {
        radius: 5
        color: Atmosphere.secondaryColor
        border.width: 1
        border.color: Atmosphere.primaryAlphaColor
    }

    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: 100 }
    }

    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: 100 }
    }
}
