pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.Common

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: root

        required property var modelData

        // Fade the greeter in at start and out again once auth succeeds, so
        // neither end of the login is a hard cut. GreeterContent.memoryFlushDelayMs
        // holds the session launch long enough for the fade-out to finish.
        property bool shown: false
        readonly property int fadeDuration: 220

        screen: modelData
        anchors {
            left: true
            right: true
            top: true
            bottom: true
        }
        exclusionMode: ExclusionMode.Normal
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        color: "transparent"

        GreeterContent {
            anchors.fill: parent
            screen: root.modelData
            opacity: (!root.shown || GreeterState.unlocking) ? 0 : 1

            Behavior on opacity {
                NumberAnimation {
                    duration: root.fadeDuration
                    easing.type: Easing.OutCubic
                }
            }
        }

        // Next tick, so the Behavior animates from 0 instead of starting at 1.
        Component.onCompleted: Qt.callLater(() => root.shown = true)
    }
}
