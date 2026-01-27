import QtQuick
import QtQuick.Controls.Basic

Button {
    id: root

    property alias backgroundColor: back.color
    property alias backgroundBorderColor: back.border.color
    property alias backgroundBorderWidth: back.border.width
    property alias backgroundRadius: back.radius
    property alias backgroundTopRightRadius: back.topRightRadius

    spacing: 10
    padding: 5
    hoverEnabled: true
    font.family: Dark64.fontMedium.name
    font.pointSize: 10
    font.weight: 500
    icon.color: Dark64.colorControlBase
    palette.buttonText: Dark64.colorControlLighter

    background: Rectangle {
        id: back
        color: "transparent"
        border.color: "transparent"
        border.width: 0
        radius: Dark64.sizeBorderRadius
    }
}
