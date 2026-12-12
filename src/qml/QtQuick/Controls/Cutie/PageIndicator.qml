import QtQuick
import QtQuick.Templates as T
import Cutie

T.PageIndicator {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 6
    spacing: 6

    delegate: Rectangle {
        required property int index
        required property bool pressed
        implicitWidth: 8
        implicitHeight: 8
        radius: width / 2
        color: index === control.currentIndex ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: index === control.currentIndex ? 1.0 : (pressed ? 0.7 : 0.35)
        Behavior on opacity { OpacityAnimator { duration: 100 } }
    }

    contentItem: Row {
        spacing: control.spacing
        Repeater {
            model: control.count
            delegate: control.delegate
        }
    }
}
