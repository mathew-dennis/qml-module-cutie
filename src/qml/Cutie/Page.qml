import QtQuick
import QtQuick.Templates as T
import QtQuick.Window
import Qt5Compat.GraphicalEffects
import Cutie

T.Page {
    background: null

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
        implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
        implicitContentHeight + topPadding + bottomPadding)

    readonly property Item pageContainer: T.SwipeView.view

    property bool backNavigation: T.SwipeView.index > 0
    property bool isCurrentItem: T.SwipeView.isCurrentItem
    property bool swipeNavigationEnabled: true
    property bool isReady: false

    Component.onCompleted: {
        isReady = true;
    }
    
    RadialGradient {
        opacity: (isCurrentItem && backNavigation && isReady) ? 1.0 : 0.0
        width: 25
        height: 25
        gradient: Gradient {
            GradientStop { position: 0.0; color: Atmosphere.textColor }
            GradientStop { position: 0.5; color: "transparent" }
        }
        anchors.horizontalCenter: parent.left
        anchors.top: parent.top
        anchors.topMargin: 22
        anchors.leftMargin: 25
        Behavior on opacity {
            NumberAnimation { properties: "opacity"; easing.type: Easing.InOutQuad; duration: 500 }
        }
    }
}
