import QtQuick

Rectangle {
    id: root

    signal clicked

    border.width: Dark64.sizeBorder
    border.color: Dark64.colorBorder
    color: Dark64.colorAccent
    radius: 10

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
            top: parent.top
            left: parent.left
            bottom: parent.bottom
            topMargin: 3
            bottomMargin: 3
            leftMargin: 5
        }
        width: height
        padding: 6
        icon.width: width
        icon.height: height
        icon.source: "qrc:/icons/icon/excel.svg"
        icon.color: hoverHandler.hovered ? Dark64.colorIconActive : Dark64.colorIconInactive
    }

    Text {
        anchors {
            top: parent.top
            left: i.right
            bottom: parent.bottom
            right: parent.right
            leftMargin: 6
        }
        verticalAlignment: Text.AlignVCenter
        text: "Загрузить файл"
        font.family: Dark64.fontMedium.name
        font.pointSize: 11.5
        color: hoverHandler.hovered ? Dark64.colorPrimaryText : Dark64.colorSecondaryText

        Behavior on color {
            ColorAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }
}
