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
}
