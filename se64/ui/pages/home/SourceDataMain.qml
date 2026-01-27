import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import QtQuick.Dialogs

Rectangle {
    id: r
    property SourceDataMainPresenter presenter: FactoryPresenter.createSourceDataMainPresenter(this)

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

    FileDialog {
        id: fileDialog
        title: "Выберите файл"
        nameFilters: ["Excel file (*.xlsx)"]
        fileMode: FileDialog.OpenFile

        onAccepted: {
            r.presenter.openFile(selectedFile);
        }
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
                text: "Исходные данные"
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

        spacing: 14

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

        InputBlock64 {
            title: "Исходный файл:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Файл, используемый для генерации"

            Button64 {
                Layout.preferredWidth: 400
                Layout.preferredHeight: 30

                padding: 0
                backgroundColor: Dark64.colorBackgroundLighter
                backgroundBorderColor: hovered ? Dark64.colorHighlighted : Dark64.colorBorder
                backgroundBorderWidth: Dark64.sizeBorder
                backgroundRadius: 4
                palette.buttonText: Dark64.colorControlLighter

                text: "Выбрать файл"

                onClicked: {
                    fileDialog.open();
                }
            }
        }

        InputBlock64 {
            title: "Имя файла:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Имя файла, используемого для генерации"

            TextFrame64 {
                Layout.preferredWidth: 400
                Layout.preferredHeight: 30
                textColor: r.presenter.fileName === "" ? Dark64.colorControlBase : Dark64.colorControlLighter
                text: r.presenter.fileName === "" ? "test.xlsx" : r.presenter.fileName
            }
        }

        InputBlock64 {
            title: "Исходная позиция:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Исходник данных внутри файла. Лист - Excel-файл"

            ComboBox64 {
                Layout.preferredWidth: 400
                Layout.preferredHeight: 30
                currentIndex: -1

                textColor: currentIndex === -1 ? Dark64.colorControlBase : Dark64.colorControlLighter
                displayText: currentIndex === -1 ? "Sheet1" : currentText
                model: r.presenter.sources

                onCurrentTextChanged: {
                    r.presenter.setSource(currentText);
                }
            }
        }

        InputBlock64 {
            title: "Условие:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Условие выборки. Диапазон колонок - Excel-файл"

            TextField64 {
                Layout.preferredWidth: 400
                Layout.preferredHeight: 30
                placeholderText: "B6:F6"
                text: r.presenter.condition

                onEditingFinished: {
                    if (text === "") {
                        return;
                    }

                    r.presenter.condition = text;
                }
            }
        }
    }
}
