import QtQuick
import Cutie

Rectangle {
    id: root

    property string title
    property string subText
    property int padding: 20
    property alias spacing: body.spacing
    default property alias content: body.data

    width: parent ? parent.width - 32 : implicitWidth
    anchors.horizontalCenter: parent ? parent.horizontalCenter : undefined
    implicitWidth: 300
    implicitHeight: column.implicitHeight + padding * 2
    radius: 16
    color: Qt.alpha(Atmosphere.secondaryAlphaColor, 0.1)

    Column {
        id: column
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: root.padding }
        spacing: 12

        Column {
            width: parent.width
            spacing: 6
            visible: root.title !== "" || root.subText !== ""

            CutieLabel {
                width: parent.width
                visible: text !== ""
                text: root.title
                font.pixelSize: 16
                font.bold: true
                wrapMode: Text.WordWrap
            }

            CutieLabel {
                width: parent.width
                visible: text !== ""
                text: root.subText
                font.pixelSize: 13
                opacity: 0.7
                wrapMode: Text.WordWrap
            }
        }

        Column {
            id: body
            width: parent.width
            spacing: 16
        }
    }
}
