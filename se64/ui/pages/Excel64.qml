import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Effects
import QtQuick.VectorImage

ColumnLayout {
    id: root

    property PExcel presenter: FactoryPresenter.createExcel(this)

    Connections {
        target: root.presenter

        function onFileOpenedChanged() {
            matching.presenter.fileOpenedChanged();
            matching.presenter.wsNamesChanged();
        }
    }

    spacing: 0

    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 80
        Layout.leftMargin: 50
        Layout.rightMargin: 50
        color: "red"
        //Layout.topMargin: 25

        // ColumnLayout {
        //     anchors.fill: parent
        //     Text {
        //         id: pageTitle
        //         Layout.fillHeight: true
        //         text: "Excel generator"
        //         color: Dark64.colorPrimaryText
        //         font.family: Dark64.fontTitle.name
        //         font.pointSize: 22
        //         font.weight: 800
        //         horizontalAlignment: Text.AlignLeft
        //         verticalAlignment: Text.AlignVCenter
        //     }

        //     Text {
        //         Layout.fillHeight: true
        //         text: "Figma генератор для Excel файлов"
        //         color: Dark64.colorSecondaryText
        //         font.family: Dark64.fontMedium.name
        //         font.pointSize: 11.5
        //         horizontalAlignment: Text.AlignLeft
        //         verticalAlignment: Text.AlignVCenter
        //     }
        // }
    }

    Rectangle {
        color: Dark64.colorBorder
        Layout.fillWidth: true
        Layout.preferredHeight: Dark64.sizeBorder
    }

    RowLayout {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.leftMargin: 50
        spacing: 0

        Item {
            Layout.fillHeight: true
            Layout.preferredWidth: 210

            ColumnLayout {
                anchors {
                    top: parent.top
                    right: parent.right
                    left: parent.left
                    bottom: parent.bottom
                    rightMargin: 10
                    topMargin: 30
                }

                FileDialog {
                    id: fileDialog
                    title: "Выберите файл"
                    fileMode: FileDialog.OpenFile
                    nameFilters: ["Excel (*.xlsx)", "Все файлы (*)"]

                    onAccepted: {
                        root.presenter.openFile(selectedFile);
                    }
                }

                Button64 {
                    Layout.fillWidth: true
                    text: root.presenter.fileOpened ? root.presenter.fileName : "Загрузить"
                    spacing: 15
                    icon.width: 30
                    icon.height: 30
                    font.pointSize: 12
                    padding: 9
                    rightPadding: 15
                    backgroundColor: Dark64.colorAccent
                    backgroundBorderColor: Dark64.colorBorder
                    backgroundBorderWidth: Dark64.sizeBorder
                    icon.source: "qrc:/icons/icon/excel.svg"
                    Layout.rightMargin: 15

                    onClicked: {
                        fileDialog.open();
                    }
                }

                Button64 {
                    text: "Соотнесения"
                    spacing: 25
                    icon.width: 30
                    icon.height: 30
                    rightPadding: 25
                    font.pointSize: 12
                    padding: 9
                    active: true
                    Layout.topMargin: 15
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }

                Button64 {
                    Layout.fillWidth: true
                    text: "Закончить"
                    spacing: 15
                    icon.width: 30
                    icon.height: 30
                    font.pointSize: 12
                    padding: 9
                    rightPadding: 15
                    backgroundColor: Dark64.colorAccent
                    backgroundBorderColor: Dark64.colorBorder
                    backgroundBorderWidth: Dark64.sizeBorder
                    icon.source: "qrc:/icons/icon/excel.svg"
                    Layout.bottomMargin: 30
                    Layout.rightMargin: 15
                    enabled: root.presenter.fileOpened

                    onClicked: {
                        root.presenter.closeFile();
                    }
                }
            }
        }

        Rectangle {
            color: Dark64.colorBorder
            Layout.preferredWidth: Dark64.sizeBorder
            Layout.fillHeight: true
        }

        StackLayout {
            id: stack
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.bottomMargin: 30
            Layout.topMargin: 30
            Layout.leftMargin: 30
            Layout.rightMargin: 30

            currentIndex: 0

            ExcelMatching64 {
                id: matching
            }
        }
    }
}
