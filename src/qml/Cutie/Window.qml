import QtQuick
import QtQuick.Templates as T
import QtQuick.Window
import Cutie

Window {
    id: root
    visible: true
    readonly property bool isFullScreen: visibility === Window.FullScreen
    readonly property bool isMaximized: visibility === Window.Maximized
    readonly property bool isWindowed: visibility === Window.Windowed

    readonly property bool _needsBackgroundBlur: isWindowed
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        z: -1
        color: "black"
        visible: root._needsBackgroundBlur && !_backgroundBlur.blurred
    }

    BackgroundBlur {
        id: _backgroundBlur
        window: root
        enabled: root._needsBackgroundBlur
    }

    property Item initialPage: null
    property Item firstChildPage: null
    property int layoutBreakpoint: 800

    property bool allowSplitLayout: true
    readonly property bool splitLayout: allowSplitLayout && width >= layoutBreakpoint

    readonly property CutiePageStack pageStack: _pageStack

    Component.onCompleted: {
        _pageStack.push(initialPage)
        if (firstChildPage) {
            firstChildPage.parent = _placeholder
            firstChildPage.anchors.fill = _placeholder
        }
        _syncRootPage()
    }

    onSplitLayoutChanged: _syncRootPage()

    // Only the root page changes pane: left of the divider when wide,
    // index 0 of the stack when compact.
    function _syncRootPage() {
        if (splitLayout && _pageStack.itemAt(0) === initialPage) {
            _sidebar.addItem(_pageStack.takeItem(0))
            // apps may bind the root page's size to the window; pin it to the sidebar
            initialPage.width = Qt.binding(() => _sidebar.width)
            initialPage.height = Qt.binding(() => _sidebar.height)
        }
        else if (!splitLayout && _sidebar.count > 0) {
            _pageStack.clear()   // drop the detail history, compact starts at the root page
            _pageStack.insertItem(0, _sidebar.takeItem(0))
        }
    }

    property CutieToastHandler toastHandler: toastHandler

    CutieToastHandler {
        id: toastHandler
    }

    T.SwipeView {
        id: _sidebar
        interactive: false
        contentItem: ListView {
            model: _sidebar.contentModel
            interactive: false
            orientation: ListView.Horizontal
        }
        visible: splitLayout
        width: Math.min(360, Math.max(280, parent.width * 0.34))
        anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
    }

    Rectangle {
        x: _sidebar.width
        width: 1
        height: parent.height
        visible: splitLayout
        color: Atmosphere.secondaryAlphaColor
    }

    // Shown in the right pane while the stack is empty.
    Item {
        id: _placeholder
        anchors.fill: _pageStack
        visible: splitLayout && _pageStack.count === 0
    }

    CutiePageStack {
        id: _pageStack
        anchors.fill: parent
        clip: true   // keep the neighbouring page from drawing over the sidebar
        anchors.leftMargin: splitLayout ? _sidebar.width + 1 : 0
    }
}