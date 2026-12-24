import QtQuick
import QtQuick.Templates as T
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Cutie

T.TextField {
    id: root
    
    color: Atmosphere.textColor
    clip: true
    font.family: "Lato"
    font.pixelSize: 15 
    padding: 10
    implicitWidth: Math.max(contentWidth, placeholder.implicitWidth) + leftPadding + rightPadding
    implicitHeight: Math.max(40, contentHeight + topPadding + bottomPadding)
    verticalAlignment: TextInput.AlignVCenter
    placeholderTextColor: Qt.alpha(Atmosphere.textColor, 0.5)
    selectionColor: Atmosphere.accentColor
    selectedTextColor: Atmosphere.textColor

    // templates don't draw the placeholder themselves
    Text {
        id: placeholder
        x: root.leftPadding
        y: root.topPadding
        width: root.width - root.leftPadding - root.rightPadding
        height: root.height - root.topPadding - root.bottomPadding
        visible: !root.length && !root.preeditText
        text: root.placeholderText
        font: root.font
        color: root.placeholderTextColor
        verticalAlignment: root.verticalAlignment
        elide: Text.ElideRight
    }
    background: Rectangle {
        id: backgroundRect
        anchors.bottom: parent.bottom
        height: 3
        x: 5
        width: parent.width - 10
        radius: 2
        color: parent.focus ? Atmosphere.accentColor : Atmosphere.primaryAlphaColor
    }
}