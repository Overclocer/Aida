import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

RowLayout {
    id: root

    spacing: 7

    property string title: ""
    property string description: ""
    default property alias children: root.data
    clip: true
    height: 30
    // Заголовок
    Text {
        Layout.fillHeight: true
        Layout.alignment: Qt.AlignLeft
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        text: root.title
        font.family: Dark64.fontMedium.name
        font.pointSize: 10
        font.weight: 500
        color: Dark64.colorControlLighter

        HoverHandler {
            id: hover
        }

        Tooltip64 {
            parent: parent
            visible: hover.hovered && root.description != ""
            text: root.description
            delay: 500
        }
    }

    Item {
        Layout.fillWidth: true
        Layout.fillHeight: true
    }
}
