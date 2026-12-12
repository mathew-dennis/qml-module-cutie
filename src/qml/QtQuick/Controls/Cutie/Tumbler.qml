import QtQuick
import QtQuick.Templates as T
import Cutie

T.Tumbler {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, 60)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, 180)
    font.pixelSize: 15
    font.family: "Lato"

    delegate: Text {
        required property var modelData
        required property int index
        text: modelData
        font: control.font
        color: T.Tumbler.displacement === 0 ? Atmosphere.accentColor : Atmosphere.textColor
        opacity: Math.max(0.15, 1.0 - Math.abs(T.Tumbler.displacement) / (control.visibleItemCount / 2))
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    contentItem: PathView {
        id: pathView
        implicitWidth: 60
        implicitHeight: 180
        clip: true
        model: control.model
        delegate: control.delegate
        pathItemCount: control.visibleItemCount + 1
        preferredHighlightBegin: 0.5
        preferredHighlightEnd: 0.5
        dragMargin: width / 2

        path: Path {
            startX: pathView.width / 2
            startY: -pathView.delegateHeight / 2
            PathLine {
                x: pathView.width / 2
                y: pathView.pathItemCount * pathView.delegateHeight - pathView.delegateHeight / 2
            }
        }

        property real delegateHeight: control.availableHeight / control.visibleItemCount
    }

    background: Rectangle {
        radius: 5
        color: Atmosphere.primaryAlphaColor
    }
}
