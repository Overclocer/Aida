import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

RowLayout {
    id: root

    required property var func
    required property string text
    property string icon
    property bool active

    spacing: 0

    HoverHandler {
        id: menuBarHoverHandler
    }

    TapHandler {
        onTapped: root.func()
    }

    Rectangle {
        Layout.leftMargin: 30
        Layout.preferredWidth: 5
        Layout.preferredHeight: button.height
        color: root.active ? Dark64.colorHighlighted : "transparent"
        radius: 5
    }

    Button {
        id: button
        Layout.leftMargin: 15
        spacing: 15
        icon.width: 30
        icon.height: 30
        icon.source: root.icon
        padding: 4
        font.family: Dark64.fontMedium.name
        font.pointSize: 12
        font.weight: 500
        text: root.text

        onClicked: {
            root.func()
        }

        states: [
            State {
                name: "hovered"
                when: menuBarHoverHandler.hovered && !root.active
                PropertyChanges {
                    target: button
                    palette.buttonText: Dark64.colorHighlighted
                }

                PropertyChanges {
                    target: button
                    icon.color: Dark64.colorHighlighted
                }
            },
            State {
                name: "free"
                when: !menuBarHoverHandler && !root.active
                PropertyChanges {
                    target: button
                    palette.buttonText: Dark64.colorPrimaryText
                }

                PropertyChanges {
                    target: button
                    icon.color: Dark64.colorIcon
                }
            },
            State {
                name: "active"
                when: root.active
                PropertyChanges {
                    target: button
                    palette.buttonText: Dark64.colorHighlighted
                }

                PropertyChanges {
                    target: button
                    icon.color: Dark64.colorHighlighted
                }
            }
        ]

        background: Rectangle {
            id: back
            color: "transparent"
            border.color: "transparent"
            border.width: 0
            radius: 10
        }
    }

    Item {
        Layout.fillWidth: true
        Layout.preferredHeight: root.height
    }
}
