import QtQuick
import QtQuick.Templates as T
import Cutie

T.MenuItem {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    padding: 12
    spacing: 10
    font.pixelSize: 15
    font.family: "Lato"

    indicator: Rectangle {
        implicitWidth: 20
        implicitHeight: 20
        x: control.mirrored ? control.width - width - control.rightPadding : control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        visible: control.checkable
        radius: 4
        color: control.checked ? Atmosphere.accentColor : Atmosphere.primaryAlphaColor
        border.width: control.checked ? 0 : 1
        border.color: Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5

        Text {
            anchors.centerIn: parent
            text: "\u2713"
            font.pixelSize: 13
            font.bold: true
            color: Atmosphere.textColor
            visible: control.checked
        }
    }

    arrow: Text {
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        visible: control.subMenu
        text: control.mirrored ? "\u25C2" : "\u25B8"
        font.pixelSize: 14
        color: Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
    }

    contentItem: Text {
        leftPadding: !control.mirrored && control.checkable ? control.indicator.width + control.spacing : 0
        rightPadding: (control.mirrored && control.checkable ? control.indicator.width + control.spacing : 0)
                      + (!control.mirrored && control.subMenu ? control.arrow.width + control.spacing : 0)
        text: control.text
        font: control.font
        color: Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        implicitWidth: 200
        implicitHeight: 40
        radius: 5
        color: Atmosphere.secondaryColor
        opacity: control.highlighted || control.down ? 0.75 : 0
    }
}
