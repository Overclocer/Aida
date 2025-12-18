pragma ComponentBehavior: Bound

import QtCore
import QtQuick
import QtQuick.VectorImage
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Effects

Window {
    id: r

    minimumWidth: 1600
    minimumHeight: 900

    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.Window
    title: qsTr("Se64")
    visible: true

    AppFrame64 {
        window: r

        Item {
            id: menuBar64

            readonly property int sizeFull: 260
            readonly property int sizeCollapsed: 80

            property Button64 activeItem: defaultActive

            anchors {
                top: parent.top
                left: parent.left
                bottom: parent.bottom

                bottomMargin: Dark64.sizeBorderRadius
                topMargin: Dark64.sizeBorderRadius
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
                x: menuBarHoverHandler.hovered ? 17 : -90
                width: parent.width
                height: 40
                text: "AIDA"
                color: Dark64.colorPrimaryText
                font.family: Dark64.fontTitle.name
                font.pointSize: 18
                font.weight: 800

                Behavior on x {
                    NumberAnimation {
                        duration: Dark64.baseAnimationMS
                        easing.type: Easing.InOutCubic
                    }
                }
            }

            ColumnLayout {
                anchors {
                    top: appTitle.bottom
                    right: parent.right
                    left: parent.left
                    bottom: parent.bottom
                    topMargin: 15
                }

                width: parent.width
                spacing: 0

                Button64 {
                    id: defaultActive
                    text: "Главная"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/home.svg"
                    font.pointSize: 12
                    padding: 9
                    active: true

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 0;
                    }
                }

                Button64 {
                    text: "Шаблоны"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/template.svg"
                    font.pointSize: 12
                    padding: 9

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 1;
                    }
                }

                Button64 {
                    text: "Excel генератор"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/excel.svg"
                    font.pointSize: 12
                    padding: 9
                    Layout.topMargin: 30

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 2;
                    }
                }

                Button64 {
                    text: "SQL генератор"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/database.svg"
                    font.pointSize: 12
                    padding: 9

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 3;
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }

                Button64 {
                    text: "Настройки"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/settings.svg"
                    font.pointSize: 12
                    padding: 9

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 4;
                    }
                }

                Button64 {
                    text: "Помощь"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    leftPadding: 25
                    rightPadding: 25
                    icon.source: "qrc:/icons/icon/help.svg"
                    font.pointSize: 12

                    onClicked: {
                        menuBar64.activeItem.active = false;
                        active = true;
                        menuBar64.activeItem = this;
                        stack.currentIndex = 5;
                    }
                }
            }
        }

        Rectangle {
            anchors {
                top: parent.top
                left: menuBar64.right
                right: parent.right
                bottom: parent.bottom
            }
            topLeftRadius: Dark64.sizeBorderRadius
            bottomRightRadius: r.visibility === Window.Maximized ? 0 : 10
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            color: Dark64.colorBackground

            RectangularShadow {
                anchors.fill: parent
                antialiasing: true
                z: -1
                radius: Math.max(parent.topLeftRadius, parent.bottomRightRadius)
                blur: Dark64.blurShadow
                spread: 0
                color: Dark64.colorShadow
                cached: true
                offset.x: -2
                offset.y: -2
            }

            Item {
                id: header
                anchors {
                    top: parent.top
                    right: parent.right
                    left: parent.left
                }
                height: 50
            }

            StackLayout {
                id: stack

                currentIndex: 0

                anchors {
                    top: header.bottom
                    right: parent.right
                    left: parent.left
                    bottom: parent.bottom
                }

                Home64 {
                    opacity: stack.currentIndex === 0 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
                Template64 {
                    opacity: stack.currentIndex === 1 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
                Excel64 {
                    opacity: stack.currentIndex === 2 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
                SQL64 {
                    opacity: stack.currentIndex === 3 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
                Settings64 {
                    opacity: stack.currentIndex === 4 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
                Help64 {
                    opacity: stack.currentIndex === 5 ? 1 : 0
                    Behavior on opacity {
                        NumberAnimation {
                            duration: Dark64.baseAnimationMS
                            easing.type: Easing.InOutCubic
                        }
                    }
                }
            }
        }
    }
}
