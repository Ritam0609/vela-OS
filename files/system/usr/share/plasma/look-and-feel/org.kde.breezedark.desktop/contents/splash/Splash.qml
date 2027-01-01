import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    anchors.fill: parent
    color: "#090B12"

    property int stage

    // Subtle deep-space ambient gradient
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#0D1324" }
            GradientStop { position: 0.5; color: "#090B12" }
            GradientStop { position: 1.0; color: "#120D22" }
        }
    }

    // Soft glowing liquid-glass orb
    Rectangle {
        id: glow
        width: 240
        height: 240
        radius: 120
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -36
        opacity: 0.35
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#5CE1FF" }
            GradientStop { position: 1.0; color: "#7B61FF" }
        }

        SequentialAnimation on scale {
            loops: Animation.Infinite
            NumberAnimation { from: 0.92; to: 1.08; duration: 2200; easing.type: Easing.InOutSine }
            NumberAnimation { from: 1.08; to: 0.92; duration: 2200; easing.type: Easing.InOutSine }
        }
    }

    // Rotating translucent glass ring
    Rectangle {
        id: glassRing
        width: 112
        height: 112
        radius: 56
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -36
        color: "#1AFFFFFF"
        border.width: 2
        border.color: "#66FFFFFF"

        Rectangle {
            width: 34
            height: 34
            radius: 17
            x: 16
            y: 12
            color: "#38FFFFFF"
        }

        RotationAnimation on rotation {
            from: 0
            to: 360
            duration: 9000
            loops: Animation.Infinite
        }
    }

    // Clean "Vela OS" title
    Text {
        id: title
        text: "Vela OS"
        color: "#F5F7FF"
        font.family: "Inter"
        font.pixelSize: 36
        font.weight: Font.Medium
        font.letterSpacing: 1.5
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: glassRing.bottom
        anchors.topMargin: 28
        opacity: 0

        NumberAnimation on opacity {
            from: 0
            to: 1
            duration: 900
            easing.type: Easing.OutCubic
        }
    }

    // Minimal glass loading bar
    Rectangle {
        width: 160
        height: 4
        radius: 2
        color: "#22FFFFFF"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: title.bottom
        anchors.topMargin: 24
        clip: true

        Rectangle {
            id: progress
            height: parent.height
            radius: 2
            width: Math.max(24, (parent.width / 6) * Math.max(1, root.stage))
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#5CE1FF" }
                GradientStop { position: 1.0; color: "#9E7BFF" }
            }

            Behavior on width {
                NumberAnimation { duration: 400; easing.type: Easing.OutCubic }
            }
        }
    }
}
