import QtQuick
import QtQuick.Templates as T
import Cutie

T.SpinBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentItem.implicitWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             40)
    padding: 6
    leftPadding: padding + (control.mirrored ? up.indicator.width : down.indicator.width)
    rightPadding: padding + (control.mirrored ? down.indicator.width : up.indicator.width)
    font.pixelSize: 15
    font.family: "Lato"

    contentItem: TextInput {
        text: control.displayText
        font: control.font
        color: Atmosphere.textColor
        selectionColor: Atmosphere.accentColor
        selectedTextColor: Atmosphere.textColor
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        readOnly: !control.editable
        validator: control.validator
        inputMethodHints: control.inputMethodHints
    }

    up.indicator: Rectangle {
        x: control.mirrored ? 0 : control.width - width
        height: control.height
        implicitWidth: 40
        radius: 5
        color: Atmosphere.primaryColor
        opacity: control.up.pressed ? 0.75 : 1
        Text {
            anchors.centerIn: parent
            text: "+"
            font.pixelSize: 18
            color: Atmosphere.textColor
        }
    }

    down.indicator: Rectangle {
        x: control.mirrored ? control.width - width : 0
        height: control.height
        implicitWidth: 40
        radius: 5
        color: Atmosphere.primaryColor
        opacity: control.down.pressed ? 0.75 : 1
        Text {
            anchors.centerIn: parent
            text: "\u2212"
            font.pixelSize: 18
            color: Atmosphere.textColor
        }
    }

    background: Rectangle {
        radius: 5
        color: Atmosphere.primaryAlphaColor
        border.width: control.activeFocus ? 2 : 0
        border.color: Atmosphere.accentColor
    }
}