import QtQuick
import QtQuick.Templates as T

T.StackView {
    id: control

    popEnter: Transition {
        XAnimator {
            from: (control.mirrored ? -1 : 1) * -control.width * 0.3
            to: 0
            duration: 200
            easing.type: Easing.OutCubic
        }
        OpacityAnimator {
            from: 0.5
            to: 1.0
            duration: 200
        }
    }

    popExit: Transition {
        XAnimator {
            from: 0
            to: (control.mirrored ? -1 : 1) * control.width
            duration: 200
            easing.type: Easing.OutCubic
        }
        OpacityAnimator {
            from: 1.0
            to: 0.0
            duration: 200
        }
    }

    pushEnter: Transition {
        XAnimator {
            from: (control.mirrored ? -1 : 1) * control.width
            to: 0
            duration: 200
            easing.type: Easing.OutCubic
        }
        OpacityAnimator {
            from: 0.0
            to: 1.0
            duration: 200
        }
    }

    pushExit: Transition {
        XAnimator {
            from: 0
            to: (control.mirrored ? -1 : 1) * -control.width * 0.3
            duration: 200
            easing.type: Easing.OutCubic
        }
        OpacityAnimator {
            from: 1.0
            to: 0.5
            duration: 200
        }
    }

    replaceEnter: Transition {
        OpacityAnimator {
            from: 0.0
            to: 1.0
            duration: 200
        }
    }

    replaceExit: Transition {
        OpacityAnimator {
            from: 1.0
            to: 0.0
            duration: 200
        }
    }
}
