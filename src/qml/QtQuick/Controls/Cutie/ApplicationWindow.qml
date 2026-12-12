import QtQuick
import QtQuick.Templates as T
import Cutie

T.ApplicationWindow {
    id: window
    color: "transparent"

    background: Rectangle {
        color: Atmosphere.primaryAlphaColor
    }

    BackgroundBlur {
        window: window
    }
}
