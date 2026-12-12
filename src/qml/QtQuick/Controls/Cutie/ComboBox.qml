import QtQuick
import QtQuick.Templates as T
import Cutie

T.ComboBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             40)
    leftPadding: 12
    rightPadding: 34
    font.pixelSize: 15
    font.family: "Lato"

    delegate: ItemDelegate {
        required property var model
        required property int index
        width: control.width
        text: model[control.textRole]
        highlighted: control.highlightedIndex === index
    }

    indicator: Text {
        x: control.width - width - 12
        y: (control.height - height) / 2
        text: "\u25BE"
        color: Atmosphere.textColor
        font.pixelSize: 16
    }

    contentItem: Text {
        text: control.displayText
        font: control.font
        color: Atmosphere.textColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: 5
        color: Atmosphere.primaryColor
        border.width: control.visualFocus || control.popup.visible ? 2 : 0
        border.color: Atmosphere.accentColor
        opacity: control.enabled ? 1 : 0.5
    }

    popup: T.Popup {
        y: control.height + 2
        width: control.width
        implicitHeight: Math.min(contentItem.implicitHeight + 2 * padding, 300)
        padding: 5

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
        }

        background: Rectangle {
            radius: 5
            color: Atmosphere.secondaryAlphaColor
            border.width: 1
            border.color: Atmosphere.primaryAlphaColor
        }
    }
}