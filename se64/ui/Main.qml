pragma ComponentBehavior: Bound

import QtCore
import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Effects

Window {
    id: r

    minimumWidth: 1280
    minimumHeight: 720

    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.Window
    title: qsTr("Se64")
    visible: true

    AppFrame64 {
        id: root

        window: r

        namePage: "главная"

        Item {
            id: menuWrap

            anchors {
                top: parent.top
                bottom: parent.bottom
                left: parent.left
            }

            width: 42

            ColumnLayout {
                id: menu

                property int activeIndex: 0

                anchors.fill: parent
                anchors.margins: 6
                spacing: 7

                Button64 {
                    id: defaultActive

                    readonly property int index: 0

                    Layout.fillWidth: true
                    Layout.preferredHeight: width
                    icon.source: "qrc:/icons/icon/home.svg"
                    padding: 1
                    backgroundRadius: 4
                    backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                    icon.color: index === parent.activeIndex ? Dark64.colorControlLighter : Dark64.colorControlBase

                    onClicked: {
                        parent.activeIndex = index;
                        root.namePage = "главная";
                    }

                    Tooltip64 {
                        parent: parent
                        visible: parent.hovered
                        text: qsTr("Главная страница")
                        delay: 500
                    }
                }

                // Button64 {
                //     readonly property int index: 1

                //     Layout.fillWidth: true
                //     Layout.preferredHeight: width
                //     icon.source: "qrc:/icons/icon/gallery.svg"
                //     padding: 1
                //     backgroundRadius: 4
                //     backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                //     icon.color: index === parent.activeIndex ? Dark64.colorControlLighter : Dark64.colorControlBase

                //     onClicked: {
                //         parent.activeIndex = index;
                //         root.namePage = "галерея";
                //     }

                //     Tooltip64 {
                //         parent: parent
                //         visible: parent.hovered
                //         text: qsTr("Галерея генерации")
                //         delay: 500
                //     }
                // }

                // Button64 {
                //     readonly property int index: 2

                //     Layout.fillWidth: true
                //     Layout.preferredHeight: width
                //     icon.source: "qrc:/icons/icon/template.svg"
                //     padding: 1
                //     backgroundRadius: 4
                //     backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                //     icon.color: index === parent.activeIndex ? Dark64.colorControlLighter : Dark64.colorControlBase

                //     onClicked: {
                //         parent.activeIndex = index;
                //         root.namePage = "шаблоны";
                //     }

                //     Tooltip64 {
                //         parent: parent
                //         visible: parent.hovered
                //         text: qsTr("Шаблоны генерации")
                //         delay: 500
                //     }
                // }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }

                Button64 {
                    readonly property int index: 1//3

                    Layout.fillWidth: true
                    Layout.preferredHeight: width
                    icon.source: "qrc:/icons/icon/settings.svg"
                    padding: 1
                    backgroundRadius: 4
                    backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                    icon.color: index === parent.activeIndex ? Dark64.colorControlLighter : Dark64.colorControlBase

                    onClicked: {
                        parent.activeIndex = index;
                        root.namePage = "настройки";
                    }

                    Tooltip64 {
                        parent: parent
                        visible: parent.hovered
                        text: qsTr("Настройки")
                        delay: 500
                    }
                }

                // Button64 {
                //     readonly property int index: 4

                //     Layout.fillWidth: true
                //     Layout.preferredHeight: width
                //     icon.source: "qrc:/icons/icon/help.svg"
                //     padding: 1
                //     backgroundRadius: 4
                //     backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                //     icon.color: index === parent.activeIndex ? Dark64.colorControlLighter : Dark64.colorControlBase

                //     onClicked: {
                //         parent.activeIndex = index;
                //         root.namePage = "помощь";
                //     }

                //     Tooltip64 {
                //         parent: parent
                //         visible: parent.hovered
                //         text: qsTr("Помощь")
                //         delay: 500
                //     }
                // }
            }
        }

        Rectangle {
            id: sep1

            anchors {
                top: parent.top
                bottom: parent.bottom
                left: menuWrap.right
            }

            width: Dark64.sizeBorder
            color: Dark64.colorBorder
        }

        StackLayout {
            anchors {
                top: parent.top
                right: parent.right
                left: sep1.right
                bottom: parent.bottom
            }

            currentIndex: menu.activeIndex

            HomeMain {}

            SettingsMain {}
        }
    }
}
