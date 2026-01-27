import QtQuick
import QtQuick.Controls.Basic

TextField {
    id: r

    hoverEnabled: enabled ? true : false
    color: Dark64.colorControlLighter
    font.family: Dark64.fontMedium.name
    font.pointSize: 10
    leftPadding: 15
    placeholderTextColor: Dark64.colorControlBase
    rightPadding: 15
    verticalAlignment: Text.AlignVCenter

    background: Rectangle {
        id: background

        border.color: r.activeFocus ? Dark64.colorHighlighted : Dark64.colorBorder
        border.width: Dark64.sizeBorder
        color: Dark64.colorBackgroundLighter
        radius: 4
    }
}
