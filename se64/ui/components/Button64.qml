import QtQuick
import QtQuick.Controls.Basic

Button {
    id: root

    property bool active: false
    property alias backgroundColor: back.color
    property alias backgroundBorderColor: back.border.color
    property alias backgroundBorderWidth: back.border.width

    spacing: 10
    padding: 5
    hoverEnabled: true
    font.family: Dark64.fontMedium.name
    font.pointSize: 11.5

    states: [
        State {
            name: "hovered"
            when: root.hovered && !root.active && root.enabled
            PropertyChanges {
                target: root
                palette.buttonText: Dark64.colorPrimaryText
            }

            PropertyChanges {
                target: root
                icon.color: Dark64.colorIconActive
            }
        },
        State {
            name: "free"
            when: !root.hovered && !root.active && root.enabled
            PropertyChanges {
                target: root
                palette.buttonText: Dark64.colorSecondaryText
            }

            PropertyChanges {
                target: root
                icon.color: Dark64.colorIconInactive
            }
        },
        State {
            name: "active"
            when: root.active && root.enabled
            PropertyChanges {
                target: root
                palette.buttonText: Dark64.colorPrimaryText
            }

            PropertyChanges {
                target: root
                icon.color: Dark64.colorIconActive
            }
        },
        State {
            name: "disabled"
            when: !root.enabled
            PropertyChanges {
                target: root
                palette.buttonText: Dark64.colorSecondaryText
            }

            PropertyChanges {
                target: root
                icon.color: Dark64.colorIconInactive
            }

            PropertyChanges {
                target: root
                opacity: 0.3
            }
        }
    ]

    Behavior on icon.color {
        ColorAnimation {
            duration: Dark64.baseAnimationMS
            easing.type: Easing.InOutCubic
        }
    }

    Behavior on palette.buttonText {
        ColorAnimation {
            duration: Dark64.baseAnimationMS
            easing.type: Easing.InOutCubic
        }
    }

    Behavior on opacity {
        NumberAnimation {
            duration: Dark64.baseAnimationMS
            easing.type: Easing.InOutCubic
        }
    }

    background: Rectangle {
        id: back
        color: "transparent"
        border.color: "transparent"
        border.width: 0
        radius: 10
    }
}
