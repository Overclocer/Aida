pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic

ComboBox {
    id: r
    property alias backgroundBorderColor: backgroundMain.border.color
    property alias textColor: text.color

    hoverEnabled: true

    background: Rectangle {
        id: backgroundMain

        anchors.fill: r
        border.color: r.activeFocus ? Dark64.colorHighlighted : Dark64.colorBorder
        border.width: Dark64.sizeBorder
        color: Dark64.colorBackgroundLighter
        radius: 4
    }

    contentItem: Text {
        id: text

        color: Dark64.colorControlLighter
        elide: Text.ElideRight
        font.family: Dark64.fontMedium.name
        font.pointSize: 10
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
        height: 30

        background: Rectangle {
            color: "transparent"
        }

        contentItem: Text {
            color: delegate.ListView.isCurrentItem ? Dark64.colorHighlighted : Dark64.colorControlLighter
            elide: Text.ElideRight
            font.family: Dark64.fontMedium.name
            font.pointSize: 10
            text: delegate.model[r.textRole]
            verticalAlignment: Text.AlignVCenter
        }
    }

    indicator: Canvas {
        id: canvas

        property bool opened: r.down

        contextType: "2d"
        height: 6
        width: 10
        x: r.width - width - r.rightPadding
        y: r.topPadding + (r.availableHeight - height) / 2

        onOpenedChanged: requestPaint()
        onPaint: {
            var ctx = getContext("2d");
            ctx.reset();
            ctx.translate(width / 2, height / 2);
            if (opened) {
                ctx.rotate(Math.PI);
                ctx.fillStyle = Dark64.colorHighlighted;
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
        y: r.height - Dark64.sizeBorder + 7

        background: Rectangle {
            color: Dark64.colorBackgroundLighter
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            radius: 4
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
