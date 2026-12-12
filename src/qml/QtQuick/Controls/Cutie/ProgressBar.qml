import QtQuick
import QtQuick.Templates as T
import Cutie

T.ProgressBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    background: Rectangle {
        implicitWidth: 200
        implicitHeight: 6
        radius: 3
        color: Atmosphere.primaryAlphaColor
    }

    contentItem: Item {
        implicitWidth: 200
        implicitHeight: 6
        clip: true

        Rectangle {
            visible: !control.indeterminate
            width: control.visualPosition * parent.width
            height: parent.height
            radius: 3
            color: Atmosphere.accentColor
        }

        Rectangle {
            id: indeterminateBar
            visible: control.indeterminate
            width: parent.width * 0.35
            height: parent.height
            radius: 3
            color: Atmosphere.accentColor

            SequentialAnimation on x {
                running: control.indeterminate && control.visible
                loops: Animation.Infinite
                NumberAnimation {
                    from: -indeterminateBar.width
                    to: indeterminateBar.parent.width
                    duration: 1200
                    easing.type: Easing.InOutQuad
                }
            }
        }
    }
}
