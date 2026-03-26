import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt.labs.animation

Item {
    id: r
    property HomeMainPresenter presenter: FactoryPresenter.createHomeMainPresenter(this)

    Rectangle {
        id: toolbar
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: 42
        color: Dark64.colorBackgroundBase

        RowLayout {
            anchors.fill: parent
            anchors.margins: 6
            spacing: 7

            Button64 {
                id: defaultActive

                readonly property int index: 0

                Layout.fillHeight: true
                Layout.preferredWidth: height
                icon.source: "qrc:/icons/icon/home.svg"
                padding: 1
                backgroundRadius: 4
                backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
                icon.color: Dark64.colorControlLighter

                onClicked: {
                    parent.activeIndex = index;
                    root.namePage = "главная";
                }

                Tooltip64 {
                    parent: parent
                    visible: parent.hovered
                    text: qsTr("Главная страница")
                    delay: 500
                }
            }
        }
    }

    Rectangle {
        anchors {
            top: toolbar.bottom
            left: parent.left
            right: parent.right
        }
        height: Dark64.sizeBorder
        color: Dark64.colorBorder
    }

    Column {
        anchors {
            top: toolbar.bottom
            left: parent.left
            right: parent.right
            margins: 10
            topMargin: 20
        }
        spacing: 10

        InputBlock64 {
            width: parent.width
            title: "Имя ноды"
            description: "Имя текстовой ноды в Figma"

            TextField64 {
                id: nodeNameField
                Layout.fillWidth: true
                placeholderText: "Title"
            }
        }

        InputBlock64 {
            width: parent.width
            title: "Цвет текста"
            description: "Цвет заливки текста в формате #RRGGBB"

            TextField64 {
                id: colorField
                Layout.fillWidth: true
                placeholderText: "#FFFFFF"
                maximumLength: 7
                validator: RegularExpressionValidator {
                    regularExpression: /^#[0-9A-Fa-f]{0,6}$/
                }
            }
        }

        Button64 {
            width: parent.width
            text: qsTr("Применить цвет")
            backgroundColor: Dark64.colorHighlighted
            enabled: nodeNameField.text.length > 0 && colorField.text.length === 7
            onClicked: {
                r.presenter.setTextColor(nodeNameField.text, colorField.text)
            }
        }
    }
}
