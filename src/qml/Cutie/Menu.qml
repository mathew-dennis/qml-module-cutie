import QtQuick
import QtQuick.Templates as T
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Cutie

T.Menu {
	id: root
	x: 20
	y: parent.height + 10
	width: parent.width - 40
	modal: true
	dim: false
	topPadding: 5
	bottomPadding: 10
	margins: 0

	implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
	    implicitContentWidth + leftPadding + rightPadding)
	implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
	    implicitContentHeight + topPadding + bottomPadding)

	// used for Action entries
	delegate: CutieMenuItem {}

	contentItem: ListView {
		implicitHeight: contentHeight
		model: root.contentModel
		currentIndex: root.currentIndex
		interactive: contentHeight > height
		clip: true
	}

	background: Rectangle {
		id: backgroundRect
		anchors.fill: parent
		radius: 5
		color: Atmosphere.primaryColor
	}

	enter: Transition {
		NumberAnimation { 
			property: "opacity"
			duration: 100
			from: 0.0
			to: 1.0 
		}
	}

	exit: Transition {
		NumberAnimation { 
			property: "opacity"
			duration: 100
			from: 1.0
			to: 0.0 
		}
	}
}