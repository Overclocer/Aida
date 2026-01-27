import QtQuick
import QtQuick.Controls
import QtQuick.Effects

ToolTip {
    id: root
    background: Rectangle {
        color: Dark64.colorBackgroundTooltip
        border.width: 0
        border.color: "transparent"
        radius: 4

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

    contentItem: Text {
        id: textItem
        font.family: Dark64.fontMedium.name
        font.pointSize: 9
        font.weight: 500
        text: root.text
        color: Dark64.colorTextTooltip
    }
}
