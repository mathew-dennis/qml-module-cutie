import QtQuick
import Cutie

// A toggle row for grouping inside a CutieContainer: no background or padding.
CutieToggleCard {
    width: parent ? parent.width : implicitWidth
    color: "transparent"
    padding: 0
    // reach into the container padding to line up with CutieToggleCard
    rightMargin: -20
    spacing: 12
    textSpacing: 2
    titleBold: false
    subTextOpacity: 0.7
}
