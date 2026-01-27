import QtQuick
import QtQuick.Effects
import QtQuick.Layouts

Rectangle {
    id: r

    property real dragStartX: 0
    property real dragStartY: 0
    property int widthParent: parent.width
    property int heightParent: parent.height

    width: 300
    height: 300
    color: Dark64.colorBackgroundBase
    radius: Dark64.sizeBorderRadius
    border.color: Dark64.colorBorder
    border.width: Dark64.sizeBorder

    z: 1
    focus: true
    onActiveFocusChanged: {
        z = activeFocus ? 2 : 1;
    }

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

    Item {
        id: headerWrap

        anchors {
            top: r.top
            right: r.right
            left: r.left
            margins: 4
            leftMargin: 6
        }

        height: 42

        RowLayout {
            id: header

            anchors.fill: headerWrap
            anchors.margins: 6
            spacing: 7

            Text {
                id: headerText
                Layout.fillWidth: true
                Layout.fillHeight: true
                text: "Формат сохранения"
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
                font.family: Dark64.fontMedium.name
                font.pointSize: 10.5
                font.weight: 500
                color: Dark64.colorControlLighter

                MouseArea {
                    id: dragArea
                    anchors.fill: parent
                    drag.target: r

                    onPressed: function (mouse) {
                        r.dragStartX = mouse.x;
                        r.dragStartY = mouse.y;
                        r.focus = true;
                    }

                    onReleased: function (mouse) {}

                    onPositionChanged: function (mouse) {
                        var newX = r.x + mouse.x - r.dragStartX;
                        var newY = r.y + mouse.y - r.dragStartY;

                        // Ограничиваем перемещение внутри родителя r
                        newX = Math.max(0, Math.min(newX, r.widthParent - r.width));
                        newY = Math.max(0, Math.min(newY, r.heightParent - r.height));

                        r.x = newX;
                        r.y = newY;
                    }
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/close.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Закрыть")
                    delay: 500
                }

                onClicked: {
                    r.visible = false;
                }
            }
        }
    }
}
