pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic

ComboBox {
    id: r

    background: Rectangle {
        id: backgroundMain

        anchors.fill: r
        border.color: Dark64.colorBorder
        border.width: Dark64.sizeBorder
        color: Dark64.colorAccent
        radius: 10

        Behavior on border.color {
            NumberAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }
    }

    contentItem: Text {
        id: text

        color: Dark64.colorPrimaryText
        elide: Text.ElideRight
        font.family: Dark64.fontMedium.name
        font.pointSize: 11.5
        leftPadding: 15
        rightPadding: r.indicator.width + r.spacing + 15
        text: r.displayText
        verticalAlignment: Text.AlignVCenter
    }

    delegate: ItemDelegate {
        id: delegate

        required property int index
        required property var model

        leftPadding: 15
        rightPadding: 15
        width: r.width

        background: Rectangle {
            color: "transparent"
        }

        contentItem: Text {
            color: delegate.ListView.isCurrentItem ? Dark64.colorPrimaryText : Dark64.colorSecondaryText
            elide: Text.ElideRight
            font.family: Dark64.fontMedium.name
            font.pointSize: 11.5
            text: delegate.model[r.textRole]
            verticalAlignment: Text.AlignVCenter
        }
    }

    indicator: Canvas {
        id: canvas

        property bool opened: r.down

        contextType: "2d"
        height: 8
        width: 12
        x: r.width - width - r.rightPadding
        y: r.topPadding + (r.availableHeight - height) / 2

        onOpenedChanged: requestPaint()
        onPaint: {
            var ctx = getContext("2d");
            ctx.reset();
            ctx.translate(width / 2, height / 2);
            if (opened) {
                ctx.rotate(Math.PI);
                ctx.fillStyle = Dark64.colorPrimaryText;
            } else {
                ctx.fillStyle = Dark64.colorBorder;
            }
            ctx.beginPath();
            ctx.moveTo(-width / 2, -height / 2);
            ctx.lineTo(width / 2, -height / 2);
            ctx.lineTo(0, height / 2);
            ctx.closePath();
            ctx.fill();
        }
    }

    popup: Popup {
        height: Math.min(listView.contentHeight, r.Window.height * 0.5)
        padding: 1
        width: r.width
        y: r.height - Dark64.sizeBorder

        /* Анимация появления */
        Behavior on y {
            NumberAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: Dark64.baseAnimationMS
                easing.type: Easing.InOutCubic
            }
        }

        onVisibleChanged: {
            if (visible) {
                y = r.height - Dark64.sizeBorder + 6;
                opacity = 1;
            } else {
                y = r.height - Dark64.sizeBorder;
                opacity = 0;
            }
        }

        opacity: 0

        background: Rectangle {
            color: Dark64.colorAccent
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            radius: 10
        }

        contentItem: ListView {
            id: listView

            clip: true
            currentIndex: r.highlightedIndex
            implicitHeight: contentHeight
            model: r.popup.visible ? r.delegateModel : null

            ScrollIndicator.vertical: ScrollIndicator {}
        }
    }
}
