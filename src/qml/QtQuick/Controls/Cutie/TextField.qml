import QtQuick
import QtQuick.Templates as T
import Cutie

T.TextField {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    padding: 10
    font.pixelSize: 15
    font.family: "Lato"
    color: Atmosphere.textColor
    placeholderTextColor: Atmosphere.secondaryColor
    selectionColor: Atmosphere.accentColor
    selectedTextColor: Atmosphere.textColor
    verticalAlignment: TextInput.AlignVCenter

    background: Rectangle {
        radius: 5
        color: Atmosphere.primaryAlphaColor
        border.width: control.activeFocus ? 2 : 0
        border.color: Atmosphere.accentColor
    }
}
