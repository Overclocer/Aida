pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import QtQuick.Dialogs

Rectangle {
    id: r
    property MatchingMainPresenter presenter: FactoryPresenter.createMatchingMainPresenter(this)

    property real dragStartX: 0
    property real dragStartY: 0
    property int widthParent: parent.width
    property int heightParent: parent.height

    color: Dark64.colorBackgroundBase
    radius: Dark64.sizeBorderRadius
    border.color: Dark64.colorBorder
    border.width: Dark64.sizeBorder

    z: 1
    focus: true
    onActiveFocusChanged: {
        z = activeFocus ? 2 : 1;
    }

    height: headerWrap.height + content.implicitHeight + headerWrap.anchors.margins * 2 + content.anchors.topMargin + content.anchors.bottomMargin + border.width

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
        }

        height: 42

        RowLayout {
            id: header

            anchors.fill: headerWrap
            anchors.margins: 6
            anchors.leftMargin: 15
            anchors.rightMargin: 15
            spacing: 7

            Text {
                id: headerText
                Layout.fillWidth: true
                Layout.fillHeight: true
                text: "Соотнесения"
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10.5
                font.weight: 600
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
                icon.source: "qrc:/icons/icon/add.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Добавить соотнесение")
                    delay: 500
                }

                onClicked: {
                    r.presenter.addEmpty();
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/delete.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Удалить соотнесение")
                    delay: 500
                }

                onClicked: {
                    r.presenter.removeSelected(listView.currentIndex);
                }
            }

            Button64 {
                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/close_big.svg"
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

    ColumnLayout {
        id: content

        spacing: 7

        anchors {
            top: headerWrap.bottom
            right: parent.right
            left: parent.left
            bottom: parent.bottom
            topMargin: 10
            leftMargin: 15
            rightMargin: 15
            bottomMargin: 15
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            spacing: 7

            Text {
                Layout.preferredWidth: implicitWidth + 8
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignLeft
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
                text: "№"
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10
                font.weight: 600
                color: Dark64.colorControlLighter
            }

            Text {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "Тип данных"
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10
                font.weight: 600
                color: Dark64.colorControlLighter
            }

            Text {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "Figma слой"
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10
                font.weight: 600
                color: Dark64.colorControlLighter
            }

            Text {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "Колонка данных"
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10
                font.weight: 600
                color: Dark64.colorControlLighter
            }

            Text {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: "Дополнение"
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10
                font.weight: 600
                color: Dark64.colorControlLighter
            }
        }

        ListView {
            id: listView

            Layout.minimumHeight: 450
            Layout.maximumHeight: 450
            Layout.fillWidth: true
            spacing: 10
            currentIndex: -1
            clip: true

            model: r.presenter.matchingListModel

            delegate: RowLayout {
                id: delegate

                required property int index
                required property string layerFigma
                required property string column
                required property string addition
                required property int type

                width: ListView.view.width
                height: 30
                spacing: 7

                Text {
                    Layout.preferredWidth: implicitWidth + 8
                    Layout.fillHeight: true
                    Layout.alignment: Qt.AlignLeft
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    text: (delegate.index + 1) + "."
                    font.family: Dark64.fontMedium.name
                    font.pointSize: 10
                    font.weight: 500
                    color: listView.currentIndex === delegate.index ? Dark64.colorHighlighted : Dark64.colorControlLighter

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (listView.currentIndex === delegate.index) {
                                listView.currentIndex = -1;
                            } else {
                                listView.currentIndex = delegate.index;
                            }
                        }
                    }
                }

                ComboBox64 {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    backgroundBorderColor: activeFocus || listView.currentIndex === delegate.index ? Dark64.colorHighlighted : Dark64.colorBorder
                    model: r.presenter.matchingListModel.types
                    currentIndex: delegate.type
                    onActivated: r.presenter.matchingListModel.setData(r.presenter.matchingListModel.index(delegate.index, 0), currentIndex, MatchingListModel.TypeRole)
                }

                ComboBox64 {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    textColor: currentIndex === -1 ? Dark64.colorControlBase : Dark64.colorControlLighter
                    displayText: currentIndex === -1 ? "Rectangle1" : currentText
                    backgroundBorderColor: activeFocus || listView.currentIndex === delegate.index ? Dark64.colorHighlighted : Dark64.colorBorder
                    model: r.presenter.matchingListModel.layers
                    currentIndex: model.indexOf(delegate.layerFigma)
                    onActivated: r.presenter.matchingListModel.setData(r.presenter.matchingListModel.index(delegate.index, 0), currentText, MatchingListModel.LayerRole)
                }

                ComboBox64 {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    textColor: currentIndex === -1 ? Dark64.colorControlBase : Dark64.colorControlLighter
                    displayText: currentIndex === -1 ? "DataColumn1" : currentText
                    backgroundBorderColor: activeFocus || listView.currentIndex === delegate.index ? Dark64.colorHighlighted : Dark64.colorBorder
                    model: r.presenter.matchingListModel.columns
                    onActivated: r.presenter.matchingListModel.setData(r.presenter.matchingListModel.index(delegate.index, 0), currentText, MatchingListModel.ColumnRole)
                    currentIndex: model.indexOf(delegate.column)
                }

                ComboBox64 {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    textColor: currentIndex === -1 ? Dark64.colorControlBase : Dark64.colorControlLighter
                    displayText: currentIndex === -1 ? "Addition1" : currentText
                    backgroundBorderColor: activeFocus || listView.currentIndex === delegate.index ? Dark64.colorHighlighted : Dark64.colorBorder
                    model: delegate.type === 0 ? r.presenter.matchingListModel.additionsText : r.presenter.matchingListModel.additionsImage
                    onActivated: r.presenter.matchingListModel.setData(r.presenter.matchingListModel.index(delegate.index, 0), currentText, MatchingListModel.AdditionRole)
                    currentIndex: model.indexOf(delegate.addition)
                }
            }
        }
    }
}
