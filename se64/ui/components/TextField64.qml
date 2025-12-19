import QtQuick
import QtQuick.Controls.Basic

TextField {
    id: r

    color: Dark64.colorPrimaryText
    enabled: parent.enabled
    font.family: Dark64.fontMedium.name
    font.pointSize: 11.5
    leftPadding: 15
    placeholderTextColor: Dark64.colorSecondaryText
    rightPadding: 15
    verticalAlignment: Text.AlignVCenter

    background: Rectangle {
        id: background

        border.color: Dark64.colorBorder
        border.width: Dark64.sizeBorder
        color: Dark64.colorAccent
        radius: 10
    }
}
