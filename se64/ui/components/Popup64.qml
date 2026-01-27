import QtQuick
import QtQuick.Controls

Popup {
    id: popup
    width: 300
    height: 120
    modal: false
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    parent: Overlay.overlay
    x: (parent.width - width) / 2
    y: parent.height - height - 20

    background: Rectangle {
        radius: 12
        color: "#2c3e50"
        border.color: "#1abc9c"
        border.width: 1
    }

    contentItem: Item {
        anchors.fill: parent

        Text {
            text: "Custom Popup"
            color: "white"
            anchors.centerIn: parent
            font.pixelSize: 18
        }
    }

    enter: Transition {
        NumberAnimation {
            property: "opacity"
            from: 0
            to: 1
            duration: 200
        }
    }

    exit: Transition {
        NumberAnimation {
            property: "opacity"
            from: 1
            to: 0
            duration: 150
        }
    }
}
