import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import QtQuick.Dialogs

Rectangle {
    id: r
    property SaveFormatMainPresenter presenter: FactoryPresenter.createSaveFormatMainPresenter(this)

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
        z = activeFocus ? 2 : 1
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

    FolderDialog {
        id: folderDialog
        title: "Выберите папку для сохранения"

        onAccepted: {
            r.presenter.setCurrentFolderPath(folderDialog.selectedFolder)
        }
    }

    MouseArea {
        id: dragArea
        anchors.fill: parent
        drag.target: r

        onPressed: function (mouse) {
            r.dragStartX = mouse.x
            r.dragStartY = mouse.y
            r.focus = true
        }

        onReleased: function (mouse) {}

        onPositionChanged: function (mouse) {
            var newX = r.x + mouse.x - r.dragStartX
            var newY = r.y + mouse.y - r.dragStartY

            // Ограничиваем перемещение внутри родителя r
            newX = Math.max(0, Math.min(newX, r.widthParent - r.width))
            newY = Math.max(0, Math.min(newY, r.heightParent - r.height))

            r.x = newX
            r.y = newY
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
                text: "Формат сохранения данных"
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignVCenter
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 10.5
                font.weight: 600
                color: Dark64.colorControlLighter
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
                    r.visible = false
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
            bottomMargin: 15
            leftMargin: 15
            rightMargin: 15
        }

        InputBlock64 {
            title: "Папка:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Выбрать папку для сохранения результата генерации"

            Button64 {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 30

                padding: 0
                backgroundColor: Dark64.colorBackgroundLighter
                backgroundBorderColor: hovered ? Dark64.colorHighlighted : Dark64.colorBorder
                backgroundBorderWidth: Dark64.sizeBorder
                backgroundRadius: 4
                palette.buttonText: Dark64.colorControlLighter

                text: "Выбрать папку"

                onClicked: {
                    folderDialog.open()
                }
            }
        }

        InputBlock64 {
            title: "Текущая папка:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Текущая папка сохранения результата генерации"

            TextFrame64 {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 30
                textColor: Dark64.colorControlLighter
                text: r.presenter.currentFolderName
            }
        }

        InputBlock64 {
            title: "Формат генерации:"
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            description: "Формат изображений для результата генерации (например: .PNG/.JPEG)"

            ComboBox64 {
                Layout.preferredWidth: 200
                Layout.preferredHeight: 30

                textColor: Dark64.colorControlLighter
                model: r.presenter.typesSaveFormat

                onCurrentTextChanged: {
                    r.presenter.setTypeFormat(currentText)
                }
            }
        }

        // InputBlock64 {
        //     title: "Тип имен:"
        //     Layout.fillWidth: true
        //     Layout.preferredHeight: 30
        //     description: "Выбор типа создаваемых имен для сохранения файлов (например: дата/колонка из данных)"

        //     ComboBox64 {
        //         id: typesFormatFileName
        //         Layout.preferredWidth: 200
        //         Layout.preferredHeight: 30

        //         textColor: Dark64.colorControlLighter
        //         model: r.presenter.typesFormatFileName

        //         onCurrentIndexChanged: {
        //             r.presenter.setTypeFormatFileName(currentIndex);
        //         }
        //     }
        // }

        // InputBlock64 {
        //     title: "Колонка данных:"
        //     Layout.fillWidth: true
        //     Layout.preferredHeight: 30
        //     description: "Название колонки из исходных данных, данные которые используются для имени файла"
        //     visible: typesFormatFileName.currentIndex === 1

        //     ComboBox64 {
        //         Layout.preferredWidth: 200
        //         Layout.preferredHeight: 30

        //         textColor: Dark64.colorControlLighter
        //         model: r.presenter.columnsData

        //         onCurrentTextChanged: {}
        //     }
        // }
    }
}
