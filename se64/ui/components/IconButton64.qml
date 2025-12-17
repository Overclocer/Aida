import QtQuick
import QtQuick.Controls.Basic

import se64

Button {
    id: r

    enabled: true
    icon.width: 24
    icon.height: 24
    hoverEnabled: true
    icon.color: hovered ? Dark64.colorIconActive : Dark64.colorIconInactive

    Behavior on icon.color {
        ColorAnimation {
            duration: Dark64.baseAnimationMS
            easing.type: Easing.InOutCubic
        }
    }

    background: Rectangle {
        id: background
        color: "transparent"
    }
}
