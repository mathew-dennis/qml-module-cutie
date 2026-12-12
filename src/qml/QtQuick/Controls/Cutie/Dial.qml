import QtQuick
import QtQuick.Templates as T
import Cutie

T.Dial {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    background: Rectangle {
        x: control.width / 2 - width / 2
        y: control.height / 2 - height / 2
        implicitWidth: 120
        implicitHeight: 120
        width: Math.max(64, Math.min(control.width, control.height))
        height: width
        radius: width / 2
        color: Atmosphere.primaryAlphaColor
        border.width: 2
        border.color: control.activeFocus ? Atmosphere.accentColor : Atmosphere.secondaryAlphaColor
        opacity: control.enabled ? 1 : 0.5
    }

    handle: Rectangle {
        id: handleItem
        x: control.background.x + control.background.width / 2 - width / 2
        y: control.background.y + control.background.height / 2 - height / 2
        width: 16
        height: 16
        radius: 8
        color: control.pressed ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: control.enabled ? 1 : 0.5
        transform: [
            Translate {
                y: -Math.min(control.background.width, control.background.height) * 0.4 + handleItem.height / 2
            },
            Rotation {
                angle: control.angle
                origin.x: handleItem.width / 2
                origin.y: handleItem.height / 2
            }
        ]
    }
}
