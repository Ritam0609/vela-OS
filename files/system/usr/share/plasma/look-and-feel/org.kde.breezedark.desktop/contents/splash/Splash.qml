import QtQuick

Rectangle {
    id: root
    anchors.fill: parent
    color: "#000000"

    property int stage

    Image {
        id: logo
        source: "file:///usr/share/pixmaps/vela-logo.jpg"
        width: Math.min(parent.width * 0.45, 520)
        fillMode: Image.PreserveAspectFit
        anchors.centerIn: parent
        opacity: 0
        scale: 0.96

        ParallelAnimation {
            running: true
            NumberAnimation { target: logo; property: "opacity"; from: 0; to: 1; duration: 700; easing.type: Easing.OutCubic }
            NumberAnimation { target: logo; property: "scale"; from: 0.96; to: 1.0; duration: 800; easing.type: Easing.OutCubic }
        }
    }

    Rectangle {
        width: 180
        height: 3
        radius: 2
        color: "#1E293B"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: logo.bottom
        anchors.topMargin: 28
        clip: true

        Rectangle {
            height: parent.height
            radius: 2
            width: Math.max(24, (parent.width / 6) * Math.max(1, root.stage))
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#38BDF8" }
                GradientStop { position: 1.0; color: "#3B82F6" }
            }
            Behavior on width {
                NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
            }
        }
    }
}
