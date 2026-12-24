import QtQuick
import QtQuick.Templates as T
import Cutie

T.SwipeView {
    id: _stackView
    anchors.fill: parent

    contentItem: ListView {
        model: _stackView.contentModel
        currentIndex: _stackView.currentIndex
        interactive: _stackView.interactive
        focus: _stackView.focus
        orientation: ListView.Horizontal
        snapMode: ListView.SnapOneItem
        boundsBehavior: Flickable.StopAtBounds
        highlightRangeMode: ListView.StrictlyEnforceRange
        preferredHighlightBegin: 0
        preferredHighlightEnd: 0
        highlightMoveDuration: 250
        maximumFlickVelocity: 4 * width
    }
    interactive: currentItem ? currentItem.swipeNavigationEnabled : true

    Timer {
        id: removeTimer
        interval: 500
        repeat: false
        onTriggered: {
            while (currentIndex < count - 1) {
                takeItem(count - 1).destroy();
            }
        }
    }
    
    onCurrentIndexChanged: {
        removeTimer.start();
    }

    function removeTop() {
        while (currentIndex < count - 1) {
            takeItem(currentIndex + 1);
            removeTimer.start();
        }
    }

    readonly property Item currentPage: currentItem
    readonly property int depth: count
    
    function clear() {
        removeTimer.stop();
        while (count > 0) takeItem(count - 1).destroy();
    }
    function push(page, properties) {
        if (removeTimer.running) {
            removeTimer.stop();
            removeTimer.onTriggered();
        }
        
        if (!properties) properties = {}
        if (page instanceof Item) {
            for (p in properties) {
                page[p] = properties[p];
            }
            addItem(page);
        } else if (page instanceof Component) { 
            if (page.status == Component.Ready) {
                addItem(page.createObject(_stackView, properties));
            } else page.statusChanged.connect(() => {
                finishBaking(page, properties)
            });
        } else if (typeof page === 'string' || page instanceof String) { 
            let component = Qt.createComponent(page);
            if (component.status == Component.Ready) {
                addItem(component.createObject(_stackView, properties));
            } else component.statusChanged.connect(() => {
                finishBaking(component, properties)
            });
        }
        currentIndex = count - 1;
    }

    function replaceTop(page, properties) {
        if (count > 0) takeItem(count - 1).destroy();
        push(page, properties);
    }

    function finishBaking(page, properties) {
        if (page.status == Component.Ready)
            addItem(page.createObject(_stackView, properties));
        currentIndex = count - 1;
    }

    function pop(page) {
        if (count === 0) return;
        if (page) {
            let i = 0;
	        for (; itemAt(i) !== page; i++);
            currentIndex = i - 1;
        } else {
            currentIndex = count - 2;
        }
    }
}
