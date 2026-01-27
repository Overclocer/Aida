import QtQuick

Rectangle {
    id: r

    property alias text: t.text
    property alias textColor: t.color

    border.color: Dark64.colorBorder
    border.width: Dark64.sizeBorder
    color: Dark64.colorBackgroundLighter
    radius: 4

    Text {
        id: t
        anchors.fill: parent
        anchors.leftMargin: 15
        anchors.rightMargin: 15
        verticalAlignment: Text.AlignVCenter
        color: Dark64.colorControlLighter
        font.family: Dark64.fontMedium.name
        font.pointSize: 10
    }
}
