pragma ComponentBehavior: Bound

import QtCore
import QtQuick
import QtQuick.VectorImage
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Effects

Window {
    id: r

    minimumWidth: 1280
    minimumHeight: 720

    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.Window
    title: qsTr("Se64")
    visible: true

    AppFrame64 {
        window: r

        AppMenu64 {
            id: menuBar64

            anchors {
                top: parent.top
                left: parent.left
                bottom: parent.bottom

                bottomMargin: Dark64.sizeBorderRadius
                topMargin: Dark64.sizeBorderRadius
            }

            onRefChanged: ref => {
                stack.replace(ref, StackView.PushTransition);
            }
        }

        Rectangle {
            anchors {
                top: parent.top
                left: menuBar64.right
                right: parent.right
                bottom: parent.bottom
            }
            topLeftRadius: Dark64.sizeBorderRadius
            bottomRightRadius: r.visibility === Window.Maximized ? 0 : 10
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            color: Dark64.colorBackground

            RectangularShadow {
                anchors.fill: parent
                antialiasing: true
                z: -1
                radius: Math.max(parent.topLeftRadius, parent.bottomRightRadius)
                blur: Dark64.blurShadow
                spread: 0
                color: Dark64.colorShadow
                cached: true
                offset.x: -2
                offset.y: -2
            }

            StackView {
                id: stack
                clip: true
                anchors.fill: parent

                popEnter: Transition {
                    XAnimator {
                        from: (stack.mirrored ? -1 : 1) * -stack.width
                        to: 0
                        duration: Dark64.baseAnimationMS
                        easing.type: Easing.InOutCubic
                    }
                }

                popExit: Transition {
                    XAnimator {
                        from: 0
                        to: (stack.mirrored ? -1 : 1) * stack.width
                        duration: Dark64.baseAnimationMS
                        easing.type: Easing.InOutCubic
                    }
                }
            }
        }
    }
}
