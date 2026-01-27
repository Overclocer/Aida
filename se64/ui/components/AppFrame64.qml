import QtQuick

/*!
    @brief Экран главного окна приложения.
    @note Включает в себя границы, управление окном и само окно.
    @warning AppFrame64 должен быть первым и прямым потомком Window.
*/
Rectangle {
    id: root

    property string namePage

    required property Window window
    default property alias contentData: content.data
    // Кол-во пикслей для области резайза
    property int resizeArea: 6

    anchors.fill: parent

    color: Dark64.colorBackgroundLighter
    border.width: window.visibility === Window.Maximized ? 0 : Dark64.sizeBorder
    border.color: window.active ? Dark64.colorHighlighted : Dark64.colorBorder
    radius: window.visibility === Window.Maximized ? 0 : Dark64.sizeBorderRadius

    MouseArea {
        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }
        width: root.resizeArea
        cursorShape: Qt.SizeHorCursor
        onPressed: mouse => {
            if (mouse.button === Qt.LeftButton) {
                mouse.accepted = false;
                root.window.startSystemResize(Qt.LeftEdge);
            }
        }
    }

    MouseArea {
        anchors {
            right: parent.right
            top: parent.top
            bottom: parent.bottom
        }
        width: root.resizeArea
        cursorShape: Qt.SizeHorCursor
        onPressed: mouse => {
            if (mouse.button === Qt.LeftButton) {
                mouse.accepted = false;
                root.window.startSystemResize(Qt.RightEdge);
            }
        }
    }

    MouseArea {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: root.resizeArea
        cursorShape: Qt.SizeVerCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge);
        }
    }

    MouseArea {
        anchors {
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }
        height: root.resizeArea
        cursorShape: Qt.SizeVerCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge);
        }
    }

    MouseArea {
        anchors.left: parent.left
        anchors.top: parent.top
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeFDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge | Qt.LeftEdge);
        }
    }

    MouseArea {
        anchors.right: parent.right
        anchors.top: parent.top
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeBDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.TopEdge | Qt.RightEdge);
        }
    }

    MouseArea {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeBDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge | Qt.LeftEdge);
        }
    }

    MouseArea {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        width: root.resizeArea
        height: root.resizeArea
        cursorShape: Qt.SizeFDiagCursor
        onPressed: mouse => {
            mouse.accepted = false;
            root.window.startSystemResize(Qt.BottomEdge | Qt.RightEdge);
        }
    }

    Rectangle {
        id: frameBar
        property int iconPadding: 0
        property int iconWidth: 40
        property int iconHeight: 28

        anchors {
            top: root.top
            left: root.left
            right: root.right
            margins: Dark64.sizeBorder
        }
        color: Dark64.colorBackgroundBase
        topRightRadius: root.window.visibility === Window.Maximized ? 0 : Dark64.sizeBorderRadius
        topLeftRadius: root.window.visibility === Window.Maximized ? 0 : Dark64.sizeBorderRadius
        height: 28

        MouseArea {
            anchors.fill: parent
            propagateComposedEvents: true
            acceptedButtons: Qt.LeftButton

            onPressed: function (mouse) {
                mouse.accepted = false; // позволяем окну получить событие
                root.window.startSystemMove();
            }
        }

        Text {
            text: "aida - " + root.namePage
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            font.family: Dark64.fontSemiBold.name
            font.pointSize: 10.5
            font.weight: 600
            color: Dark64.colorControlBase
        }

        Button64 {
            id: windowClose
            anchors.right: parent.right
            width: parent.iconWidth
            height: parent.iconHeight
            icon.source: "qrc:/icons/icon/close.svg"
            padding: parent.iconPadding
            backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
            backgroundRadius: 0
            backgroundTopRightRadius: Dark64.sizeBorderRadius
            icon.color: hovered ? Dark64.colorControlLighter : Dark64.colorControlBase

            onClicked: root.window.close()

            Tooltip64 {
                parent: parent
                visible: parent.hovered
                text: qsTr("Закрыть")
                delay: 500
            }
        }

        Button64 {
            id: windowCollapse
            anchors.right: windowClose.left
            width: parent.iconWidth
            height: parent.iconHeight
            padding: parent.iconPadding
            backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
            backgroundRadius: 0
            icon.color: hovered ? Dark64.colorControlLighter : Dark64.colorControlBase
            icon.source: "qrc:/icons/icon/collapse.svg"

            onClicked: {
                if (root.window.visibility === Window.Maximized)
                    root.window.showNormal();
                else
                    root.window.showMaximized();
            }

            Tooltip64 {
                parent: parent
                visible: parent.hovered
                text: root.window.visibility === Window.Maximized ? qsTr("Восстановить") : qsTr("Развернуть")
                delay: 500
            }
        }

        Button64 {
            id: windowHide
            anchors.right: windowCollapse.left
            width: parent.iconWidth
            height: parent.iconHeight
            icon.source: "qrc:/icons/icon/line.svg"
            padding: parent.iconPadding
            backgroundColor: hovered ? Dark64.colorControlDarker : "transparent"
            backgroundRadius: 0
            icon.color: hovered ? Dark64.colorControlLighter : Dark64.colorControlBase

            onClicked: root.window.showMinimized()

            Tooltip64 {
                parent: parent
                visible: parent.hovered
                text: qsTr("Свернуть")
                delay: 500
            }
        }
    }

    Rectangle {
        id: sep

        anchors {
            top: frameBar.bottom
            right: parent.right
            left: parent.left
        }

        color: Dark64.colorBorder
        height: Dark64.sizeBorder
    }

    Item {
        id: content
        anchors {
            top: sep.bottom
            right: parent.right
            left: parent.left
            bottom: parent.bottom

            leftMargin: Dark64.sizeBorder
            rightMargin: Dark64.sizeBorder
            bottomMargin: Dark64.sizeBorder
        }
    }
}
