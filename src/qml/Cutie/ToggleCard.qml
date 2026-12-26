import QtQuick
import Cutie

Rectangle {
    id: root

    property string title
    property string subText
    property alias checked: toggle.checked
    signal toggled()

    property int padding: 20
    property int rightMargin: 10
    property int spacing: 16
    property alias textSpacing: labels.spacing
    property bool titleBold: true
    property real subTextOpacity: 0.9

    width: parent ? parent.width - 32 : implicitWidth
    anchors.horizontalCenter: parent ? parent.horizontalCenter : undefined
    implicitWidth: 300
    implicitHeight: Math.max(labels.implicitHeight, toggle.height) + padding * 2
    radius: 16
    color: Qt.alpha(Atmosphere.secondaryAlphaColor, 0.1)

    Column {
        id: labels
        anchors {
            left: parent.left
            right: toggle.left
            leftMargin: root.padding
            rightMargin: root.spacing
            verticalCenter: parent.verticalCenter
        }
        spacing: 4

        CutieLabel {
            width: parent.width
            visible: text !== ""
            text: root.title
            font.pixelSize: 15
            font.bold: root.titleBold
            wrapMode: Text.WordWrap
        }

        CutieLabel {
            width: parent.width
            visible: text !== ""
            text: root.subText
            font.pixelSize: 12
            opacity: root.subTextOpacity
            wrapMode: Text.WordWrap
        }
    }

    CutieToggle {
        id: toggle
        anchors {
            right: parent.right
            // no card padding here, the toggle brings its own
            rightMargin: root.rightMargin
            verticalCenter: parent.verticalCenter
        }
        onToggled: root.toggled()
    }
}
