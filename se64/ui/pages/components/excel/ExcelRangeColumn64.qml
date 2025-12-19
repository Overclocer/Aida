pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Controls
import QtQuick.Layouts

Popup {
    id: root

    //property alias text: message.text

    signal accepted
    signal rejected

    width: 600
    height: content.implicitHeight

    modal: true
    focus: true

    anchors.centerIn: Overlay.overlay

    Overlay.modal: Rectangle {
        color: Dark64.colorShadow

        opacity: root.opened ? 1 : 0
        radius: 10

        Behavior on opacity {
            NumberAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }

    background: Rectangle {
        radius: 10
        color: Dark64.colorBackground
        border.width: Dark64.sizeBorder
        border.color: Dark64.colorBorder

        RectangularShadow {
            anchors.fill: parent
            antialiasing: true
            z: -1
            radius: Math.max(parent.topLeftRadius, parent.bottomRightRadius)
            blur: Dark64.blurShadow
            spread: 0
            color: Dark64.colorShadow
            cached: true
            offset.x: 0
            offset.y: 0
        }
    }

    opacity: 0

    enter: Transition {
        ParallelAnimation {
            NumberAnimation {
                property: "opacity"
                from: 0
                to: 1
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }

    exit: Transition {
        ParallelAnimation {
            NumberAnimation {
                property: "opacity"
                from: 1
                to: 0
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }

    ColumnLayout {
        id: content
        anchors.fill: parent
        anchors.topMargin: 0
        anchors.rightMargin: 0
        anchors.leftMargin: 15
        anchors.bottomMargin: 15

        spacing: 18

        Item {
            Layout.preferredHeight: 40
            Layout.fillWidth: true

            Button64 {
                anchors.right: parent.right
                anchors.top: parent.top
                width: 40
                height: 40
                icon.source: "qrc:/icons/icon/close.svg"
                padding: 5
                onClicked: root.close()
            }
        }

        RowLayout {
            Layout.preferredHeight: 40
            Layout.fillWidth: true
            Layout.rightMargin: 15

            Column {
                Layout.preferredHeight: 40
                spacing: 5

                Text {
                    text: "Активный лист"
                    font.family: Dark64.fontMedium.name
                    font.pointSize: 12
                    color: Dark64.colorPrimaryText
                }

                Text {
                    text: "Выберите активный рабочий лист"
                    font.family: Dark64.fontMedium.name
                    font.pointSize: 10
                    color: Dark64.colorSecondaryText
                }
            }

            Item {
                Layout.fillWidth: true
            }

            ComboBox64 {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 40

                model: ["test", "test1"]
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Dark64.sizeBorder
            color: Dark64.colorBorder
            Layout.rightMargin: 15
        }

        RowLayout {
            Layout.preferredHeight: 40
            Layout.fillWidth: true
            Layout.rightMargin: 15
            Layout.bottomMargin: 40

            Column {
                Layout.preferredHeight: 40
                spacing: 5

                Text {
                    text: "Диапазон колонок"
                    font.family: Dark64.fontMedium.name
                    font.pointSize: 12
                    color: Dark64.colorPrimaryText
                }

                Text {
                    text: "Мяу-мяу-мяу..."
                    font.family: Dark64.fontMedium.name
                    font.pointSize: 10
                    color: Dark64.colorSecondaryText
                }
            }

            Item {
                Layout.fillWidth: true
            }

            ComboBox64 {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 40

                model: ["test", "test1"]
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }
}
