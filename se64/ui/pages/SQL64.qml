import QtQuick 2.15

Item {
    Text {
        id: none
        font.family: Dark64.fontSemiBold.name
        font.pointSize: 50
        text: "( •͡˘ _•͡˘)ノð"
        color: Dark64.colorPrimaryText
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    Text {
        anchors {
            top: none.bottom
            left: parent.left
            right: parent.right

            topMargin: 20
        }
        color: Dark64.colorPrimaryText
        font.family: Dark64.fontMedium.name
        font.pointSize: 11.5
        horizontalAlignment: Text.AlignHCenter
        text: "Здесь что-то будет, но не сегодня..."
    }
}
