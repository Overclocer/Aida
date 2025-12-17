import QtQuick

Item {
    id: root

    readonly property int sizeFull: 260
    readonly property int sizeCollapsed: 80

    property string activeRef: home.ref

    signal refChanged(ref: string)

    onActiveRefChanged: {
        refChanged(activeRef);
    }

    width: menuBarHoverHandler.hovered ? sizeFull : sizeCollapsed

    Behavior on width {
        NumberAnimation {
            duration: Dark64.baseAnimationMS
            easing.type: Easing.InOutCubic
        }
    }

    HoverHandler {
        id: menuBarHoverHandler
    }

    Text {
        id: appTitle
        anchors {
            top: parent.top
        }
        x: menuBarHoverHandler.hovered ? 17 : -80
        width: parent.width
        height: 40
        text: "SE32"
        color: Dark64.colorPrimaryText
        font.family: Dark64.fontTitle.name
        font.pointSize: 17.5
        font.weight: 800

        Behavior on x {
            NumberAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }

    AppMenuItem64 {
        id: home

        anchors {
            top: appTitle.bottom
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
            topMargin: 25
        }

        text: "Главная"
        iconPath: "qrc:/icons/icon/home.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/Home64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }

    AppMenuItem64 {
        id: template

        anchors {
            top: home.bottom
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
        }

        text: "Шаблоны"
        iconPath: "qrc:/icons/icon/template.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/Template64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }

    AppMenuItem64 {
        id: excel

        anchors {
            top: template.bottom
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
            topMargin: 30
        }

        text: "Excel генератор"
        iconPath: "qrc:/icons/icon/excel.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/Excel64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }

    AppMenuItem64 {
        id: sql

        anchors {
            top: excel.bottom
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
        }

        text: "SQL генератор"
        iconPath: "qrc:/icons/icon/database.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/SQL64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }

    AppMenuItem64 {
        id: settings

        anchors {
            bottom: info.top
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
        }

        text: "Настройки"
        iconPath: "qrc:/icons/icon/settings.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/Settings64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }

    AppMenuItem64 {
        id: info

        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right

            leftMargin: 17
            rightMargin: 17
        }

        text: "Помощь"
        iconPath: "qrc:/icons/icon/help.svg"
        active: root.activeRef === ref
        ref: "../ui/pages/Help64.qml"

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (root.activeRef !== parent.ref) {
                    root.activeRef = parent.ref;
                }
            }
        }
    }
}
