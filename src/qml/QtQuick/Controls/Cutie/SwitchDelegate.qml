import QtQuick
import QtQuick.Templates as T
import Cutie

T.SwitchDelegate {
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

    indicator: Item {
        implicitWidth: 55
        implicitHeight: 24
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        Rectangle {
            anchors.centerIn: parent
            width: parent.width
            height: 3
            radius: 2
            color: Atmosphere.primaryAlphaColor
        }

        Rectangle {
            x: control.visualPosition * (parent.width - width)
            y: (parent.height - height) / 2
            width: 20
            height: 20
            radius: 10
            color: control.checked ? Atmosphere.accentColor : Atmosphere.textColor
            opacity: control.enabled ? 1 : 0.5
            Behavior on x { enabled: !control.down; NumberAnimation { duration: 100 } }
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
