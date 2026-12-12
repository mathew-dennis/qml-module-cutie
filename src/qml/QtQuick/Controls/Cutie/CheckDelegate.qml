import QtQuick
import QtQuick.Templates as T
import Cutie

T.CheckDelegate {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    padding: 15
    spacing: 12
    font.pixelSize: 15
    font.family: "Lato"

    indicator: Rectangle {
        implicitWidth: 22
        implicitHeight: 22
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        radius: 4
        color: control.checkState !== Qt.Unchecked ? Atmosphere.accentColor : Atmosphere.primaryAlphaColor
        border.width: control.checkState === Qt.Unchecked ? 1 : 0
        border.color: Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5

        Text {
            anchors.centerIn: parent
            text: control.checkState === Qt.PartiallyChecked ? "\u2212" : "\u2713"
            font.pixelSize: 14
            font.bold: true
            color: Atmosphere.textColor
            visible: control.checkState !== Qt.Unchecked
        }
    }

    contentItem: Text {
        rightPadding: control.indicator && !control.mirrored ? control.indicator.width + control.spacing : 0
        leftPadding: control.indicator && control.mirrored ? control.indicator.width + control.spacing : 0
        text: control.text
        font: control.font
        color: Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
        elide: Text.ElideRight
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        anchors.fill: parent
        anchors.margins: 5
        radius: 5
        color: Atmosphere.secondaryAlphaColor
        opacity: control.highlighted || control.down ? 1 : 0
    }
}
