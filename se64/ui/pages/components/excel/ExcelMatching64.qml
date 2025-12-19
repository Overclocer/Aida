import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: root

    property PExcelMathcing presenter: FactoryPresenter.createExcelMatching(this)

    ExcelRangeColumn64 {
        id: confirmDialog
        //text: "Удалить файл?"

        //onAccepted: console.log("Удалено")
        //onRejected: console.log("Отменено")
    }

    Rectangle {
        id: content

        anchors {
            top: parent.top
            bottom: controlWrap.top
            right: parent.right
            left: parent.left

            bottomMargin: 30
        }

        border.color: Dark64.colorBorder
        border.width: Dark64.sizeBorder
        color: Dark64.colorBackground
        radius: 10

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
    }

    RowLayout {
        id: controlWrap
        anchors {
            bottom: parent.bottom
            right: parent.right
            left: parent.left
        }
        spacing: 15
        height: 50

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }

        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: control3.implicitWidth
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            color: Dark64.colorBackground
            radius: 10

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

            RowLayout {
                id: control3
                anchors.fill: parent
                height: 46
                spacing: 0

                Button64 {
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24
                    text: "Обновить Figma"
                    rightPadding: 10
                    icon.source: "qrc:/icons/icon/refresh.svg"
                    enabled: root.presenter.fileOpened
                }
            }
        }

        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: control.implicitWidth
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            color: Dark64.colorBackground
            radius: 10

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

            RowLayout {
                id: control
                anchors.fill: parent
                height: 46
                spacing: 0

                Button64 {
                    Layout.preferredWidth: parent.height
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24

                    icon.source: "qrc:/icons/icon/add.svg"
                    enabled: root.presenter.fileOpened
                }

                Button64 {
                    Layout.preferredWidth: parent.height
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24

                    icon.source: "qrc:/icons/icon/delete.svg"
                    enabled: root.presenter.fileOpened
                }

                Button64 {
                    Layout.preferredWidth: parent.height
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24

                    icon.source: "qrc:/icons/icon/delete_all.svg"
                    enabled: root.presenter.fileOpened
                }
            }
        }

        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: control2.implicitWidth
            border.color: Dark64.colorBorder
            border.width: Dark64.sizeBorder
            color: Dark64.colorBackground
            radius: 10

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

            RowLayout {
                id: control2
                anchors.fill: parent
                height: 46
                spacing: 0

                Button64 {
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24
                    text: "Обновить Excel"
                    rightPadding: 10
                    icon.source: "qrc:/icons/icon/refresh.svg"
                    enabled: root.presenter.fileOpened
                }

                Rectangle {
                    color: Dark64.colorBorder
                    Layout.preferredWidth: Dark64.sizeBorder
                    Layout.fillHeight: true
                    Layout.topMargin: 10
                    Layout.bottomMargin: 10
                }

                Button64 {
                    Layout.preferredHeight: parent.height
                    icon.width: 24
                    icon.height: 24
                    text: "Задать диапазон Excel"
                    rightPadding: 10
                    icon.source: "qrc:/icons/icon/range.svg"
                    enabled: root.presenter.fileOpened
                    onClicked: {
                        confirmDialog.open();
                    }
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }
}
