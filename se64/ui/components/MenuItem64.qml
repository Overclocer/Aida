import QtQuick

Rectangle {
    id: root

    property bool active: false
    property string text: ""
    property string iconPath: ""

    signal clicked

    width: parent.width
    height: 46
    color: "transparent"
    clip: true
    radius: 10

    states: [
        State {
            name: "hovered"
            when: hoverHandler.hovered && !root.active
            PropertyChanges {
                target: title
                color: Dark64.colorPrimaryText
            }

            PropertyChanges {
                target: i
                icon.color: Dark64.colorIconActive
            }
        },
        State {
            name: "free"
            when: !hoverHandler.hovered && !root.active
            PropertyChanges {
                target: title
                color: Dark64.colorSecondaryText
            }

            PropertyChanges {
                target: i
                icon.color: Dark64.colorIconInactive
            }
        },
        State {
            name: "active"
            when: root.active
            PropertyChanges {
                target: title
                color: Dark64.colorPrimaryText
            }

            PropertyChanges {
                target: i
                icon.color: Dark64.colorIconActive
            }
        }
    ]

    TapHandler {
        onTapped: {
            root.clicked();
        }
    }

    HoverHandler {
        id: hoverHandler
    }

    IconButtonNoText64 {
        id: i

        anchors {
            left: parent.left
        }

        width: root.iconPath !== "" ? root.height : 0
        height: root.iconPath !== "" ? root.height : 0
        icon.width: root.iconPath !== "" ? root.height - 16 : 0
        icon.height: root.iconPath !== "" ? root.height - 16 : 0
        visible: root.iconPath !== ""
        padding: root.iconPath !== "" ? 8 : 0
        icon.source: root.iconPath
        hoverEnabled: false
        enabled: false
    }

    Text {
        id: title
        anchors {
            right: parent.right
            top: parent.top
            bottom: parent.bottom
            left: i.right

            leftMargin: 15
        }

        verticalAlignment: Text.AlignVCenter
        text: root.text
        font.family: Dark64.fontMedium.name
        font.pointSize: 11.5

        Behavior on color {
            ColorAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }
}
