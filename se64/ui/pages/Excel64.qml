import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Effects

ColumnLayout {
    id: root
    spacing: 0

    Item {
        Layout.fillWidth: true
        Layout.preferredHeight: 70
        Layout.leftMargin: 50
        Layout.rightMargin: 50
        Layout.topMargin: 15

        ColumnLayout {
            anchors.fill: parent
            Text {
                id: pageTitle
                Layout.fillHeight: true
                text: "Excel generator"
                color: Dark64.colorPrimaryText
                font.family: Dark64.fontTitle.name
                font.pointSize: 22
                font.weight: 800
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                Layout.fillHeight: true
                text: "Figma генератор для Excel файлов"
                color: Dark64.colorSecondaryText
                font.family: Dark64.fontMedium.name
                font.pointSize: 11.5
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
            }
        }
    }

    Rectangle {
        color: Dark64.colorBorder
        Layout.fillWidth: true
        Layout.preferredHeight: Dark64.sizeBorder
        Layout.topMargin: 15
    }

    RowLayout {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.leftMargin: 50
        spacing: 0

        Menu64 {
            Layout.fillHeight: true
            Layout.preferredWidth: 280
        }

        Rectangle {
            color: Dark64.colorBorder
            Layout.fillHeight: true
            Layout.preferredWidth: Dark64.sizeBorder
        }

        Item {
            Layout.fillHeight: true
            Layout.fillWidth: true
        }

        Rectangle {
            color: "blue"
            Layout.fillHeight: true
            Layout.preferredWidth: 340
        }
    }
}
