import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: root

    property PExcelMathcing presenter: FactoryPresenter.createExcelMatching(this)

    ExcelRangeColumn64 {
        id: rangeDialog
        wsNames: root.presenter.wsNames

        onAccepted: function (wsName, range) {
            root.presenter.setActiveWsName(wsName);
            root.presenter.setRange(range);
            root.presenter.columnsNamesChanged();
        }
    }

    ExcelAddMatching64 {
        id: addMatchingDialog
        columnsNames: root.presenter.columnsNames
    }

    Item {
        id: content

        anchors {
            top: parent.top
            bottom: controlWrap.top
            right: parent.right
            left: parent.left

            bottomMargin: 30
        }

        ListModel {
            id: models
            ListElement {
                name: "Bill Smith"
                number: "555 3264"
            }
            ListElement {
                name: "John Brown"
                number: "555 8426"
            }
            ListElement {
                name: "Sam Wise"
                number: "555 0473"
            }
            ListElement {
                name: "Bill Smith"
                number: "555 3264"
            }
            ListElement {
                name: "John Brown"
                number: "555 8426"
            }
            ListElement {
                name: "Sam Wise"
                number: "555 0473"
            }
            ListElement {
                name: "Bill Smith"
                number: "555 3264"
            }
            ListElement {
                name: "John Brown"
                number: "555 8426"
            }
            ListElement {
                name: "Sam Wise"
                number: "555 0473"
            }
        }

        Rectangle {
            anchors.fill: header
            color: Dark64.colorAccent
            radius: 10
        }

        RowLayout {
            id: header
            anchors {
                top: parent.top
                right: parent.right
                left: parent.left
            }

            height: 50

            Text {
                font.family: Dark64.fontSemiBold.name
                font.pointSize: 11.5
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 2
                color: Dark64.colorSecondaryText
                font.weight: 600
                text: "Номер"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                font.family: Dark64.fontSemiBold.name
                font.weight: 600
                font.pointSize: 11.5
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 4
                color: Dark64.colorSecondaryText
                text: "Тип"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                font.family: Dark64.fontSemiBold.name
                font.weight: 600
                font.pointSize: 11.5
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 4
                color: Dark64.colorSecondaryText
                text: "Параметры вставки изображения"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                font.family: Dark64.fontSemiBold.name
                font.weight: 600
                font.pointSize: 11.5
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 4
                color: Dark64.colorSecondaryText
                text: "Excel колонка"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                font.family: Dark64.fontSemiBold.name
                font.weight: 600
                font.pointSize: 11.5
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 4
                color: Dark64.colorSecondaryText
                text: "Figma компонент"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }

        ListView {
            anchors {
                top: header.bottom
                right: parent.right
                left: parent.left
                bottom: parent.bottom
            }

            model: models
            clip: true

            delegate: Item {
                width: parent.width
                height: 50 + Dark64.sizeBorder

                RowLayout {
                    anchors {
                        top: parent.top
                        right: parent.right
                        left: parent.left
                        bottom: contentDelimeter.top
                    }

                    Text {
                        font.family: Dark64.fontMedium.name
                        font.pointSize: 11.5
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 2
                        color: Dark64.colorSecondaryText
                        text: "1"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    Text {
                        font.family: Dark64.fontMedium.name
                        font.pointSize: 11.5
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 4
                        color: Dark64.colorSecondaryText
                        text: "Изображение"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    Text {
                        font.family: Dark64.fontMedium.name
                        font.pointSize: 11.5
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 4
                        color: Dark64.colorSecondaryText
                        text: "FILL"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    Text {
                        font.family: Dark64.fontMedium.name
                        font.pointSize: 11.5
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 4
                        color: Dark64.colorSecondaryText
                        text: "MYMAY"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    Text {
                        font.family: Dark64.fontMedium.name
                        font.pointSize: 11.5
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 4
                        color: Dark64.colorSecondaryText
                        text: "myamya"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                Rectangle {
                    id: contentDelimeter
                    anchors {
                        bottom: parent.bottom
                        right: parent.right
                        left: parent.left
                    }

                    color: Dark64.colorBorder
                    height: Dark64.sizeBorder
                }
            }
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

                    onClicked: {
                        addMatchingDialog.open();
                    }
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
                        rangeDialog.open();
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
