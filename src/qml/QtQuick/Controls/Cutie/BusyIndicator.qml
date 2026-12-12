import QtQuick
import QtQuick.Templates as T
import Cutie

T.BusyIndicator {
    id: control
    implicitWidth: 40
    implicitHeight: 40
    padding: 6

    contentItem: Item {
        implicitWidth: 28
        implicitHeight: 28
        opacity: control.running ? 1 : 0
        Behavior on opacity { OpacityAnimator { duration: 250 } }

        Item {
            id: spinner
            anchors.fill: parent
            RotationAnimator on rotation {
                running: control.visible && control.running
                from: 0
                to: 360
                loops: Animation.Infinite
                duration: 1200
            }
            Repeater {
                model: 8
                Rectangle {
                    required property int index
                    x: spinner.width / 2 - width / 2
                    y: spinner.height / 2 - height / 2
                    width: 4
                    height: 4
                    radius: 2
                    color: Atmosphere.accentColor
                    opacity: (index + 1) / 8
                    transform: [
                        Translate { y: -Math.min(spinner.width, spinner.height) / 2 + 2 },
                        Rotation {
                            angle: index / 8 * 360
                            origin.x: 2
                            origin.y: 2
                        }
                    ]
                }
            }
        }
    }
}